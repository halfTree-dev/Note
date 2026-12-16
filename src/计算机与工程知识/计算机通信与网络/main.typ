#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 计算机通信与网络

=== 网络通信 LAB

下文记载一些我自己进行的网络实验，主要包含对网络通信流程，协议的探究。

==== 检查 WSL Release 和 WSLC Container 的网络路由

自从 WSL2 3.0 的发布，在 Windows 上使用容器开发变得更加便捷。以下是对 WSL2 Release 和 WSL Container 的网络路由的探究。

启用 WSL2 Release 的设备同时一般会启用 vEthernet（一个接入在宿主机上的虚拟网络设备）和 Hyper-V（一个交换机服务）。查看宿主机的邻接表有

```sh
接口: 172.28.144.1 --- 0x48
  Internet 地址         物理地址              类型
  172.28.151.241        00-15-5d-2f-4c-76     动态
  172.28.159.255        ff-ff-ff-ff-ff-ff     静态
  224.0.0.22            01-00-5e-00-00-16     静态
  224.0.0.251           01-00-5e-00-00-fb     静态
  239.255.255.250       01-00-5e-7f-ff-fa     静态
```

当启动虚拟机时，虚拟机上将会启用虚拟网络设备 `eth0`，`eth0` 将会通过 Hyper-V 交换机和 vEthernet 相连，然后将 default 路由设置为 vEthernet 的地址。

```sh
luopeiran@Luopeir:/mnt/c/Users/27292$ ip addr show
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet 10.255.255.254/32 brd 10.255.255.254 scope global lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc mq state UP group default qlen 1000
    link/ether 00:15:5d:2f:4c:76 brd ff:ff:ff:ff:ff:ff
    inet 172.28.151.241/20 brd 172.28.159.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::215:5dff:fe2f:4c76/64 scope link
       valid_lft forever preferred_lft forever
luopeiran@Luopeir:/mnt/c/Users/27292$ ip route show
default via c dev eth0 proto kernel onlink
172.28.144.0/20 dev eth0 proto kernel scope link src 172.28.151.241
```

从 WSL2 Release 上发出报文后，若报文出站，则默认路由到 172.28.144.1，然后若流量在此出站（如访问互联网），则 Windows 端的 WinNAT 服务将修改报文源地址为出站设备的 IP 地址，而不是虚拟机的，然后将流量包通过出站网络设备送出。

下文展示一个例子，例如当用户在 WSL2 Release 上 ping 公网 DNS 服务器 8.8.8.8，那么选中 WLAN 和 vEthernet 作为抓包设备时将会有以下宿主机的 Wireshark 抓包结果

- 过滤器为 `icmp and frame.interface_id == 0`

```txt
No.     Time           Source                Destination           Protocol Length Info
   1782 4.004087600    10.31.117.56          8.8.8.8               ICMP     98     Echo (ping) request  id=0x03e8, seq=1/256, ttl=63 (reply in 1909)

No.     Time           Source                Destination           Protocol Length Info
   1909 4.311941400    8.8.8.8               10.31.117.56          ICMP     98     Echo (ping) reply    id=0x03e8, seq=1/256, ttl=102 (request in 1782)
```

- 过滤器为 `icmp and frame.interface_id == 1`

```txt
No.     Time           Source                Destination           Protocol Length Info
   1755 4.004016300    172.28.151.241        8.8.8.8               ICMP     98     Echo (ping) request  id=0x3fa3, seq=1/256, ttl=64 (reply in 1899)

No.     Time           Source                Destination           Protocol Length Info
   1899 4.313678500    8.8.8.8               172.28.151.241        ICMP     98     Echo (ping) reply    id=0x3fa3, seq=1/256, ttl=101 (request in 1755)

```

观察数据包，从 WLAN 出送出的数据包和收到的数据包内容和从 vEthernet 送出与接受的数据包完全一致，但是它们的源/目的不同，这便是 WinNAT 服务进行的的报文转发。不改变报文内容但是修改 IP 地址，这样从虚拟机出站的流量就看起来是源设备的了。

接下来视角看向 WSL2 Container，对于容器而言，其网络状况略微复杂一些
```sh
root@d0e037e3ded4:/app# ip addr show
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
5: eth0@if6: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default 
    link/ether 02:42:ac:11:00:02 brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 172.17.0.2/16 brd 172.17.255.255 scope global eth0
       valid_lft forever preferred_lft forever
root@d0e037e3ded4:/app# ip route show
default via 172.17.0.1 dev eth0 
172.17.0.0/16 dev eth0 proto kernel scope link src 172.17.0.2
```

对于 `wslc` 呼出的容器，其网关为 172.17.0.1，本地地址为 172.17.0.2；实际上，测试中创建的多个容器将会被分配 172.17.0.3，172.17.0.4 ... 以此类推。

输入命令 `wslc network inspect bridge` 可以查看容器网络概况

```sh
PS D:\Projects\Note> wslc network inspect bridge
[
  {
    "Attachable": false,
    "ConfigFrom": {
      "Network": ""
    },
    "ConfigOnly": false,
    "Containers": {
      "d0e037e3ded41d64e62db11c404dafe263bccc2f713b35f3631b55b9ed5a5561": {
        "EndpointID": "fcd754c5236b04c2b8b828894e4596796da6ceb31f5c118cacd0c8c56bf38d4c",
        "IPv4Address": "172.17.0.2/16",
        "IPv6Address": "",
        "MacAddress": "02:42:ac:11:00:02",
        "Name": "rustic_dinaric"
      }
    },
    "Created": "2026-11-14T12:23:33.325979903Z",
    "Driver": "bridge",
    "EnableIPv4": true,
    "EnableIPv6": false,
    "IPAM": {
      "Config": [
        {
          "Gateway": "172.17.0.1",
          "Subnet": "172.17.0.0/16"
        }
      ],
      "Driver": "default",
      "Options": {}
    },
    "Id": "6a4439756b0aed5b2fa9f5d90ddba8038590fab97662c7b411298eb4a69001ef",
    "Ingress": false,
    "Internal": false,
    "Labels": {},
    "Name": "bridge",
    "Options": {
      "com.docker.network.bridge.default_bridge": "true",
      "com.docker.network.bridge.enable_icc": "true",
      "com.docker.network.bridge.enable_ip_masquerade": "true",
      "com.docker.network.bridge.host_binding_ipv4": "0.0.0.0",
      "com.docker.network.bridge.name": "docker0",
      "com.docker.network.driver.mtu": "1500"
    },
    "Scope": "local",
    "Status": {}
  }
]
```

一台独立的 VM 会被启动，`wslc` 容器运行时在这台 VM 的独立 netns 里#footnote[netns 指代 Network Namespace，是 Linux 提供的一种网络隔离机制，允许通过不同命名空间提供独立的网络协议栈。]搭建了一条虚拟网桥。网桥的 IP 为 `Gateway` 字段，即 172.17.0.1。所有的容器都以这台 VM 为内核执行，且其网络设备将被分配到 `Subnet`，并以 Gateway 字段作为网关。

多个进程都位于自己的命名空间中，每个进程都指向自己的命名空间实例，不会看见其它容器的网络设备或进程，它们仅能看见自己的网关 172.17.0.1。但网关不可直达宿主机，实际上容器和宿主机的交通另有方案。

实验如下：新建一个容器，开放简单 TCP Websocket 服务器在 9000 端口，然后选中 Loopback, vEthernet, WLAN 设备，设置过滤器为 tcp.port == 9000，然后再在宿主机 `ncat` 连接目标容器的服务
```sh
ncat -v 127.0.0.1 9000
```

可以抓包到三次握手和四次挥手的完整过程
```
54849	393.032529300	127.0.0.1	127.0.0.1	TCP	56	56813 → 9000 [SYN] Seq=0 Win=65535 Len=0 MSS=1460 WS=256 SACK_PERM
54850	393.032601900	127.0.0.1	127.0.0.1	TCP	56	9000 → 56813 [SYN, ACK] Seq=0 Ack=1 Win=65535 Len=0 MSS=1460 WS=256 SACK_PERM
54851	393.032638800	127.0.0.1	127.0.0.1	TCP	44	56813 → 9000 [ACK] Seq=1 Ack=1 Win=65280 Len=0
55869	404.924582100	127.0.0.1	127.0.0.1	TCP	51	56813 → 9000 [PSH, ACK] Seq=1 Ack=1 Win=65280 Len=7
55870	404.924636900	127.0.0.1	127.0.0.1	TCP	44	9000 → 56813 [ACK] Seq=1 Ack=8 Win=65280 Len=0
55875	404.929559600	127.0.0.1	127.0.0.1	TCP	60	9000 → 56813 [PSH, ACK] Seq=1 Ack=8 Win=65280 Len=16
55876	404.929600600	127.0.0.1	127.0.0.1	TCP	44	56813 → 9000 [ACK] Seq=8 Ack=17 Win=65280 Len=0
56272	408.644438800	127.0.0.1	127.0.0.1	TCP	44	56813 → 9000 [FIN, ACK] Seq=8 Ack=17 Win=65280 Len=0
56273	408.644567700	127.0.0.1	127.0.0.1	TCP	44	9000 → 56813 [ACK] Seq=17 Ack=9 Win=65280 Len=0
56276	408.645232900	127.0.0.1	127.0.0.1	TCP	44	9000 → 56813 [FIN, ACK] Seq=17 Ack=9 Win=65280 Len=0
56277	408.645265000	127.0.0.1	127.0.0.1	TCP	44	56813 → 9000 [ACK] Seq=9 Ack=18 Win=65280 Len=0
```
经由查证，所有的流量 on interface \\Device\\NPF_Loopback，也就是完整的 TCP 过程完全在本地回环上发生，与 vEthernet 和 WLAN 无关。但流量确实来源于 172.17.0.2:9000，而非日志中阐述的 127.0.0.1，这表明有进程重新进行了流量转发。

经查阅文档，这便是 WSLC 的 Consomme 网络模式。WSLC 将针对每个容器，单独拉起一个用户态进程，为每个容器都新建一个 TCP 流，在 EXPOSE 端口上将容器内的网络设备流量完全转发到被叫设备，同时接受被叫设备的流量。在 VSCode 中，可以在容器界面观察到端口映射情况。

在此处，由于容器中的 TCP Server 监听 0.0.0.0:9000，该用户态桥接进程在 172.17.0.2:9000 和 127.0.0.1:9000 之间建立连接。并在 127.0.0.1:9000 上进行监听。

从本机对该端口进行访问，客户端呼叫设备为 127.0.0.1:56813，其中 56813 为临时端口；此时 127.0.0.1:9000 接受来自对应客户端的连接，由此，在这对连接上发生的 TCP 流量将完全转发到容器和宿主机的连接上。同样的 TCP 数据交换将同步给容器。

==== 访问 HTTPS 时的流量流动情况


==== 探究 Socket.IO 的数据交换过程


