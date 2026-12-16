#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 计算机操作系统基本知识

上文已经介绍过，对于处理器而言，通过依照其指令集实现，对其进行编程，即可令其处理各式各样的任务。尽管如此，直接对处理器进行编程是非常复杂且困难的，为提高工作效率，一类被称作操作系统（OS）的软件系统被开发出来，配置在计算机硬件上，以提供一个抽象层，使得程序员能够更方便地编写程序来控制计算机的行为。

作为计算机硬件上运行的最底层软件系统，操作系统具有以下核心功能

- 进程管理与调度

  进程是一个具有独立功能的程序关于某个数据集合的一次运行活动；一个/多个应用程序会发起一个/多个进程的运行；操作系统负责管理这些进程的生命周期，包括创建、调度、终止等。

- 内存管理

  要同时支持多个进程的运行，操作系统需要管理内存的分配与保护；同时需要引入虚拟内存机制，以提供每个进程一个独立的地址空间，使得对应的程序可以独立运行，而不出现访问地址的冲突。

- 文件系统

  文件是用于访问外部存储设备数据的数据结构，其提供一套规范以方便对于储存器资源的访问。操作系统提供文件系统来管理文件的增删查改等操作，以便程序能够方便地访问和存储数据。

- 用户接口

  操作系统提供用户接口，如终端、图形用户界面，以使得用户能够与计算机进行交互。

=== 进程管理和调度

==== 进程的创建与终止

进程是一个具有独立功能的程序关于某个数据集合的一次运行活动，是操作系统进行管理的基本单位；

===== 创建进程

在 Linux 中，创建进程一般出于以下目的

- 执行一个新的程序

- 将同一个程序分出多个进程进行处理

为了

==== 由进程发起系统调用

前文提及，在 RISC-V 架构下，处理器具有特权等级机制，一般的用户程序运行在用户态（User Mode），当用户程序需要访问更高权限的资源时（如向终端打印信息），则需要发起系统调用以提权到监管态（Supervisor Mode）或机器态（Machine Mode）来执行相应的操作；

在 Linux 系统下，有一命令 `strace`，可以用于跟踪一个进程的系统调用（System Calls）和接收到的信号（Signals），以追踪进程的行为；以 `strace` 跟踪前文中“翻译与启动程序”中的 A+B 程序为例，执行
```sh
strace -o strace-output.txt -T ./main
```

得到以下抓取内容
```sh
execve("./main", ["./main"], 0x3fc934a108 /* 28 vars */) = 0 <0.001201>
brk(NULL)                               = 0x2cdacbc000 <0.000041>
faccessat(AT_FDCWD, "/etc/ld.so.preload", R_OK) = -1 ENOENT (No such file or directory) <0.000058>
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3 <0.000062>
fstat(3, {st_mode=S_IFREG|0644, st_size=24003, ...}) = 0 <0.000089>
mmap(NULL, 24003, PROT_READ, MAP_PRIVATE, 3, 0) = 0x326abfb000 <0.000083>
close(3)                                = 0 <0.000043>
openat(AT_FDCWD, "/lib/riscv64-linux-gnu/libc.so.6", O_RDONLY|O_CLOEXEC) = 3 <0.000086>
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0\363\0\1\0\0\0Ry\2\0\0\0\0\0"..., 832) = 832 <0.000047>
fstat(3, {st_mode=S_IFREG|0755, st_size=1534120, ...}) = 0 <0.000043>
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x326abf9000 <0.000058>
mmap(NULL, 1572280, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x326aa79000 <0.000057>
mmap(0x326abe8000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16f000) = 0x326abe8000 <0.000089>
mmap(0x326abed000, 48568, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x326abed000 <0.000061>
close(3)                                = 0 <0.000039>
set_tid_address(0x326abf9d50)           = 8234 <0.000039>
set_robust_list(0x326abf9d60, 24)       = 0 <0.000037>
mprotect(0x326abe8000, 12288, PROT_READ) = 0 <0.000079>
mprotect(0x2cd145d000, 4096, PROT_READ) = 0 <0.000072>
mprotect(0x326ac29000, 8192, PROT_READ) = 0 <0.000065>
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0 <0.000042>
munmap(0x326abfb000, 24003)             = 0 <0.000081>
fstat(0, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0x1), ...}) = 0 <0.000046>
getrandom("\x5c\x1f\x3f\x27\xef\x98\x8a\x7a", 8, GRND_NONBLOCK) = 8 <0.000041>
brk(NULL)                               = 0x2cdacbc000 <0.000037>
brk(0x2cdacdd000)                       = 0x2cdacdd000 <0.000055>
read(0, "1 2\n", 1024)                  = 4 <1.853887>
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0x1), ...}) = 0 <0.000052>
write(1, "The result of 1 + 2 is 3 \n", 26) = 26 <0.000060>
lseek(0, -1, SEEK_CUR)                  = -1 ESPIPE (Illegal seek) <0.000047>
exit_group(0)                           = ?
+++ exited with 0 +++
```

分析抓取内容，可以如下总结程序运行的过程

- 启动和装载

  `execve()` 函数用于执行一个程序，此时操作系统将加载 `./main` 可执行文件到内存中；随后，操作系统将解析可执行文件的头部信息，确定需要加载哪些库文件（如 libc.so.6），并将这些库文件通过 `openat()` 等函数加载到内存中；在加载过程中，操作系统还会进行内存映射（`mmap()`）以分配必要的内存空间，并设置相应的权限；

- 运行时环境准备

  操作系统将为程序设置必要的运行时环境，例如设置线程局部存储（`set_tid_address()`）和线程安全机制（`set_robust_list()`）；同时，操作系统还会调整内存保护（`mprotect()`）以确保程序的安全运行；`fstat()` 和 `getrandom()` 等函数用于获取系统信息和随机数，以满足程序的运行需求；

- 业务逻辑

  程序通过 `read()` 从标准输入读取用户输入的数据（如 "1 2\n"），并通过 `write()` 将计算结果输出到标准输出；

- 退出

  当程序执行完成后，调用 `exit_group()` 来终止程序的运行，并返回一个退出状态码。

观察耗时数据，可以发现每个系统调用的耗时基本都在微秒级别。同时，所谓 `execve()` `openat()` 等函数都不是 RISC-V 汇编语言标准的定义函数，可见这是由 Linux 操作系统提供的系统调用接口；这便是操作系统封装性的一大重要体现，为程序提供一套抽象的接口，以便程序能够方便地访问系统资源，而不需要直接操作底层硬件。

应用程序除了调用系统接口以外，更多时候是处于用户态，以处理应用程序业务逻辑，可以使用 `sar` 命令来监控程序的 CPU 使用率；以 `sar` 监控以下随机数生成与输出程序
```c
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main() {
    srand((unsigned)time(NULL));
    while (1) {
        int num = rand() % 99;
        if (num == 1) {
            printf("Strange!");
        }
    }
    return 0;
}
```

使用 `sar 1 > output.log` 命令检查程序的 CPU 使用率，得到以下输出
```sh
07:10:01        CPU     %user     %nice   %system   %iowait    %steal     %idle
07:10:02        all     46.98      0.00      2.51      0.00      0.00     50.50
07:10:03        all     46.17      0.00      2.04      0.00      0.00     51.79
07:10:04        all     47.37      0.00      2.26      0.00      0.00     50.38
07:10:05        all     47.36      0.00      2.27      0.00      0.00     50.38
07:10:06        all     46.33      0.00      2.78      0.00      0.00     50.89
07:10:07        all     47.45      0.00      1.53      0.00      0.00     51.02

Average:        all     46.94      0.00      2.23      0.00      0.00     50.82
```

这表明程序花费大量的 CPU 时间在用户态（%user）来执行应用程序的业务逻辑，并在某些时候发起系统调用（%system）来访问系统资源。

==== Linux 系统包装的系统调用与 C 标准库函数

为了在 Linux 系统上提供编程接口，Linux 内核包装了一套系统调用接口，以供所有的程序可以通过同一规定好的抽象层发起调用；这些接口以 C 语言函数的形式暴露给用户程序，C 标准库（如 glibc）提供了一套丰富的函数库，这些函数库在内部调用 Linux 系统调用来实现其功能。

可以说，Linux 系统将负责系统调用的核心代码实现在其内核中，而 C 语言提供了一套用户态封装。可以使用 `ldd` 命令来查看一个可执行文件依赖的共享库，以 `ldd` 查看前文中 A+B 程序的依赖库，得到以下输出
```sh
ldd main
        linux-vdso.so.1 (0x0000003598be6000)
        libc.so.6 => /lib/riscv64-linux-gnu/libc.so.6 (0x0000003598a57000)
        /lib/ld-linux-riscv64-lp64d.so.1 (0x0000003598be8000)
```

=== 处理并发请求

并发请求指的是同一时间段内重叠处理多个请求，而不是按顺序仅当处理完成一个请求再执行下一个（这也称作串行请求），在 IO 操作和网络编程中，这很常见。

==== 同步、异步和阻塞、非阻塞

对于系统调用 `read`，其手册 `man read` 指出
```sh
EAGAIN The  file  descriptor fd refers to a file other than a socket and has been marked nonblocking (O_NONBLOCK), and the read would block.  See open(2) for further details on the O_NON-BLOCK flag.
```

当 `read` 指明的目标是一个 socket 文件且在默认阻塞模式下，那么针对该网络连接流文件进行 `read` 操作，读取字节时，当另一方不发送消息时，该调用会一直卡住，不返回任何结果，使得下面的流程不可执行。

在这个过程中，无论执行 `read` 指令的 CPU 执行速度有多快，该指令在事实意义上不可完成，因为发送方想要发送的数据还未发出，即执行指令的准备条件不满足。

#align(center)[
  #box(stroke: 1pt, inset: 10pt)[
    称对于某操作而言，涉及的准备条件不满足时，指令挂起当前线程直到其可执行的行为称作*阻塞*，这也表现为程序在本调用处卡住。
  ]
]

对应地，当目标非 socket 文件且支持非阻塞语义 O_NONBLOCK，`read` 对应的数据还没有准备好时，调用不会卡住，`EAGAIN` 错误会被返回，表明目标未就绪，接下来的流程不会被卡住。

#align(center)[
  #box(stroke: 1pt, inset: 10pt)[
    称对于某操作而言，涉及的准备条件不满足时，指令的返回值会指明当前未就绪的状态，并将执行流返还给操作者的行为称作*非阻塞*。
  ]
]

当结果准备好了，以谁发起结果的交付请求，又可以将操作分为两类。
#align(center)[
  #box(stroke: 1pt, inset: 10pt)[
    必须由调用者自行发起结果交付的操作被称作*同步*操作。而调用者仅发起“请求”，之后等待条件、完成交付的全过程在调用者的上下文之外（如内核/运行时），完成交付后再通知调用者的模式，被称作*非同步*操作。
  ]
]

常见的操作模式包括同步阻塞、同步非阻塞、异步非阻塞，分别有下面三个例子。

```c
n = read(fd, buf, sizeof buf);
```
线程会等待 `read` 完成，然后将数据写入 `buf`。

```c
for (;;) {
    epoll_wait(epfd, events, ...);
    for (every fd is ready) {
        while ((n = read(fd, buf, sizeof buf)) > 0)
            deal_with(buf, n);
    }
}
```
`epoll_wait` 取得所有就绪的文件链表，然后由调用者执行对就绪对象的 `read`，未就绪的文件不予执行。

```js
const fs = require('fs');
fs.readFile('/etc/hosts', (err, data) => {
  console.log(data);
});
```
`fs.readFile()` 对于 Node.JS 运行时，文件操作将被委托给 libuv。由于 JS 只包含一个主线程，在该回调前的事件队列还没有处理完毕之前，该操作无法进行。

`readFile()` 的委托请求完成后。该函数下方的代码会继续执行，直到运行时将调用栈清空，执行完文件 IO，才会重新通知主线程，执行对应的回调函数 `(err, data) => {}`。

==== NodeJS Javascript/Typescript 中的异步并发机制

NodeJS 是 Javascript 运行时，主要由 v8 引擎和 libuv 组成，外加其它软件包等环境。

v8 引擎负责将 Javascript 转换为可执行的机器码，同时维护代码的调用栈；libuv 则可以完成异步 IO、与文件系统交互，与网络模块交互，同时维护事件循环和线程池。

Javascript 语言是单线程的，但是 Javascript 经常有处理并发任务的情景，例如 `setInterval` `require` `fetch`。处理并发任务的核心在于，尽管 JS 是单线程的，但是宿主运行时环境如 NodeJS 或浏览器不是。调用栈，事件循环与线程池机制可以实现并发处理机制。

NodeJS 进程启动后，以下流程被触发

1. 程序初始化；

2. 将顶层代码，即不位于任何模块中程序的入口代码加入调用栈；

  - 该过程伴随获取所有的依赖模块，主要由 `require()` 或 `import`（视语言标准）进行；

  - 注册回调事件：对于 `emitter.on()`，回调函数会被加入目标的监听器表；对于 `promise.then()`，回调会被挂载到 promise 实例；对于 setTimeout/Interval，定时器会被注册，等等；

3. 启动事件循环#footnote[参考 https://nodejs.org/learn/asynchronous-work/event-loop-timers-and-nexttick]，事件循环是一个循环过程，主要包含：

  - pending callbacks：执行上一轮中被 poll 延迟的回调。

  - idle/prepare：仅供内部使用。

  - poll：执行所有就绪的 IO 回调，poll 会尽可能阻塞，除非有将要发生的 timer 事件（如 `setInterval` `setImmediate`）。

  - check：执行 `setImmediate` 回调。

  - close：用于关闭，终止类型的回调，例如 `socket.on("close", ...)`。

  - timers：执行 `setInterval` 等定时器类型的回调。

接下来，主线程将会由调用栈和事件循环接管，执行规则是，当调用栈中还有未执行完成的回调，那么主线程执行调用栈中的代码，仅当栈空时，推进事件循环。

例如，对于以下 socket.io 服务器伪代码
```js
const io = new SocketIOServer(3000);
const fs = require('fs/promises');

async function log(line) {
  await fs.appendFile('server.log', line + '\n');
}

io.on('connection', (socket) => {
  log(`CONNECT ${socket.id}`);

  socket.on('message', async (data) => {
    await log(`ECHO ${socket.id}: ${data}`);
    socket.send(data);
  });

  socket.on('disconnect', () => {
    log(`DISCONNECT ${socket.id}`);
  });
});

setInterval(() => {
  log('SERVER ALIVE');
}, 5000);
```

首先，程序开始，顶层脚本将注册 socket 文件，timer 和各个事件的监听器加入调用栈，执行完毕后事件循环阻塞在 poll，等待读取 socket 文件直到有人链接。

- 期间当 timer 的 timeout=5000ms 到期时停止阻塞并将 timer 的回调 SERVER ALIVE 加入调用栈，调用栈完成文件请求后，重新回到队列。

- 当客户端连接，poll 被调用，调用栈中加入 accept, connection 分发等任务，完成后再提交文件写请求，用户发来信息同理。

值得注意的问题是，文件操作和网络发送是高耗时操作，事件队列显然不能承载高耗时操作，否则会影响其它任务的并发。实际上，诸如文件 IO，网络收发等异步非阻塞请求，请求会被转发到由 libuv 维护的线程池，线程池会执行真正的阻塞环节，然后再在完成时，向由 epoll 可读的 fd 管道写数据，令事件队列 poll 环节发现线程池处理完毕，将 JS 回调加入调用栈执行。

```js
socket.emit('echo', data, (ack) => {
  console.log('对端已处理:', ack);
});
```
例如，上方的代码中的发送动作本身不在事件队列中执行，实际的网络操作由线程池承担，poll 环节再在操作完成时拉起回调函数。

#line(length: 100%)

所以 JS 实际上拥有丰富的异步编程生态，以处理并发请求，Promise 是 JS/TS 的异步编程接口。总的来说，Promise 是一个对象，表示一个异步操作的结果。例如

```js
const p = fs.readFile('a.txt', 'utf8');
```

`p` 是异步非阻塞操作 `readFile` 的返回结果，由于 `readFile` 的真正工作需要等待文件系统就绪，所以该操作会被委托给线程池，在执行函数后无法瞬间得到结果，因此这里只能返回一个凭据，即 Promise。

一个 Promise 只有有三种状态：pending、fulfilled、rejected。当返回值还没有准备好，`p` 是 `Promise {<pending>}`，而当操作完成后，`p` 会成功或失败，届时才能获取真正的返回值。

因为结果产生在未来，仅有两种方式获取 Promise 中的值，一种是主动留回调函数，例如
```js
fs.readFile('example.txt', 'utf8')
  .then((content) => {
    console.log('文件内容:', content);
  })
  .catch((err) => {
    console.log('失败:', err.message);
  });

console.log('这行代码不会被上方阻塞');
```
Promise 类型具有 `then()` 和 `catch()` 方法，可以在返回值得到时将得到的真值/错误传送给用户设置的回调。

另一种是使用 `await` 关键字
```js
const content = await fs.readFile('a.txt', 'utf8');
```

await 所在的当前函数会被挂起，然后线程会被释放，允许继续执行其它事件循环或其它回调等，直到收到真值/错误后继续执行该函数。这等价为
```js
Promise.resolve(p).then((v) => {
  the_rest_of_the_func(v)
}, (e) => {
  throw e;
});
```

另外，`async` 关键字允许用户自定义异步函数，任何 async 修饰的函数，其返回值自动包装为 Promise。
```js
async function f1() { return 42; }
f1();  // Promise { fulfilled: 42 }

async function f1() { return 42; }
f2();  // Promise { rejected: Error }
```

可以使用 `then` 订阅任何 async 函数，订阅者在消息就绪时取得目标；或者用 `await` 挂起直到消息就绪；也可以临时保存 Promise，稍后订阅。甚至可以令函数自行旁路交付。

```js
// 使用 then 自行订阅
f1().then((v) => { call_back(); });

// 挂起直到就绪
const value = await f1();

// 自行保存稍后订阅
const p = f1();
p.then((v) => { call_back(); })

// 由函数自行交付
async function f1() {
  await do_something_async();
  socket.send();
}
```

==== Python 中的并发机制

Python 代码受到 Python 解释器解释并直接运行，其限制比 NodeJS 要更宽松。在 Python 中处理并发有三种常用模型。

===== Python.threading：抢占式多线程

线程是进程中的实际运作单位，表现为一条控制流。Python.threading 允许用户在一个 Python 进程中创建多个线程。多个线程可以针对并发操作进行分别执行。

创建的线程都是 OS 线程（对于 Linux 为 pthread），线程的调度由内核调度器管理。同时，Python 解释器还具备 GIL，即全局解释器锁，在任何时刻仅有一个线程可以执行 Python 字节码。所以 Python 进程中的各个线程分时间片执行，且不会同时执行致使冲突。

线程调度的核心概念包含线程的执行，阻塞，锁定，事件和条件。

```python
import threading

def worker(num):
    print(f"Worker {num} started")

threads = []
for i in range(3):
    t = threading.Thread(target=worker, args=(i,))
    threads.append(t)
    t.start()

for t in threads:
    t.join()
```
使用 `threading.Thread` 创建线程，指明工作函数，然后使用 `start()` 启动之，`join()` 会阻塞当前线程，直到指定的线程执行完成。

使用 `threading.Lock` 锁定共享资源
```python
lock = threading.Lock()
count = 0

def increment():
    global count
    with lock:
        count += 1

threads = [threading.Thread(target=increment) for _ in range(10)]
for t in threads:
    t.start()
for t in threads:
    t.join()
print(count)  # 输出: 10
```
with 语法糖自动封装代码块为 try catch 结构体，在开头执行了 `lock` 的 `__enter__()`，并在 finally 部分执行了 `__exit__()` 方法。`lock` 的 `__enter__()` 即为 `acquire()`，`__exit__()` 即为 `release()`。这使得代码块中的内容同时仅能被一个线程访问。

`threading.Event` 和 `threading.Condition` 可以用于线程流程控制；

Event 对象是一个布尔标志，使用 `set()` 和 `clear()` 置位和复位，`is_set()` 查询。对于任何线程中，可以使用 `wait()` 方法，该方法会一直阻塞直到标志置位。
```python
event = threading.Event()

def waiter():
    print("Waiting for event...")
    event.wait()
    print("Event triggered!")

t = threading.Thread(target=waiter)
t.start()

threading.Event().wait(2.0)
event.set()
t.join()
```

Condition 对象是一个触发器，进入 `wait()` 方法的线程（无论数量）会持续阻塞，直到有其它线程调用了 `notify(n=1)`，`n` 个正在等待的线程将继续运行（FIFO）。也可以使用 `notify_all()`。
```python
# 收发器模型
import random
from threading import Condition

queue = []
cond = Condition()
MAX_ITEMS = 5

def producer():
    for _ in range(10):
        with cond:
            while len(queue) >= MAX_ITEMS:
                cond.wait()
            item = random.randint(1, 100)
            queue.append(item)
            print(f"Produced {item}")
            cond.notify()

def consumer():
    for _ in range(10):
        with cond:
            while not queue:
                cond.wait()
            item = queue.pop(0)
            print(f"Consumed {item}")
            cond.notify()

threading.Thread(target=producer).start()
threading.Thread(target=consumer).start()
```

线程适合并发 IO 密集型任务，同时由锁和同步机制保证安全。但是其不适合多核 CPU 调度任务，因为 GIL 指定只能由同一时间只有一个线程执行 Python 字节码。所以如 numpy 或 scipy 带来的大型计算负载，多个计算线程不会带来增益。

上文内容参考：https://www.runoob.com/python3/python-treading.html

===== Python.multiprocessing：独立式多进程

操作系统中的 Python 进程拥有自己的解释器实例，自己的内存空间（得益于操作系统的 MMU，虚拟内存单元），与自己的 GIL，进程间在物理层面上隔离，

将 Python 字节码分配给多个 Python 进程执行，可以有效利用多核 CPU 实现真正的并行计算，同时隔离不同进程之间的故障。调度进程的跨平台手段为 Python.multiprocessing。

```python
from multiprocessing import Process
import os

# 子进程要执行的代码
def run_proc(name):
    print('Run child process %s (%s)...' % (name, os.getpid()))

if __name__=='__main__':
    print('Parent process %s.' % os.getpid())
    p = Process(target=run_proc, args=('test',))
    print('Child process will start.')
    p.start()
    p.join()
    print('Child process end.')

```
使用 `Process` 创建子进程，使用 `start()` 启动，`join()` 会阻塞当前程序，直到指定的进程执行完成。

```python
import subprocess

print('$ nslookup www.python.org')
r = subprocess.call(['nslookup', 'www.python.org'])
print('Exit code:', r)
```
`subprocess` 是轻量级子进程，可以用于 CLI 命令的执行。

进程之间是隔离的，它们不共享内存，要传递信息可以使用 `Queue`，`Pipes`，`Manager` 和 `SharedMemory`。

`Queue` 是进程安全的 FIFO 队列
```python
from multiprocessing import Process, Queue

def worker(q):
    q.put({"task": 1, "result": 42})      # 序列化后写入

if __name__ == "__main__":
    q = Queue()
    p = Process(target=worker, args=(q,))
    p.start()
    print(q.get())                         # {'task': 1, 'result': 42}
    p.join()
```

`Pipe` 构造一对 Connection 对象 child 和 parent，双方可以使用 `send()`（立刻返回，除非缓冲区满）和 `recv()`（阻塞直到收到消息）收发信息。

```python
from multiprocessing import Process, Pipe

def worker(conn):
    print(conn.recv())     # 收到任务
    conn.send("done")      # 回传结果

if __name__ == "__main__":
    parent, child = Pipe()     # 双工：两端都能收发
    p = Process(target=worker, args=(child,))
    p.start()
    parent.send("task-1")
    print(parent.recv())       # done
    p.join()
```

`Manager` 拉起一个管家进程，远程代管一个字典，任何需要访问该共享字典的进程可以向管家进程发起请求。

```python
from multiprocessing import Process, Manager

def worker(d, wid):
    result = wid * wid
    d[wid] = result

if __name__ == "__main__":
    with Manager() as mgr:
        d = mgr.dict()
        ps = [Process(target=worker, args=(d, i)) for i in range(4)]
        [p.start() for p in ps]
        [p.join() for p in ps]
        print(dict(d))          # {0: 0, 1: 1, 2: 4, 3: 9}
```

`SharedMemory` 开启一块共享内存以供各个进程读取
```python
from multiprocessing import Process, shared_memory, Lock
import struct

def reader(shm_name, lock):
    shm = shared_memory.SharedMemory(name=shm_name)
    with lock:
        value = struct.unpack("d", shm.buf[:8])[0]
    print(value)
    shm.close()

if __name__ == "__main__":
    shm = shared_memory.SharedMemory(create=True, size=8)
    lock = Lock()
    p = Process(target=reader, args=(shm.name, lock))
    p.start()
    with lock:
        shm.buf[:8] = struct.pack("d", 3.14)
    p.join()
    shm.close()
    shm.unlink()
```
`struct.pack()` 允许将数据打包为字节数组，`'d'` 指明类型为 double。`unpack` 执行对应的逆操作。`[:8]` 表明取 [0, 8) 区间内的下标。

当需要多核并行或隔离故障时，使用独立式多进程比较合理，但是进程间的通信更加困难，且由于每进程解释器独立，开销对应更大。

===== Python.asyncio：协作式单线程

如同 NodeJS 的机制，asyncio 通过 `asyncio.run(func)` 在单线程中运行一个用户态调度器，类似于 NodeJS 的事件循环。不过此处的机制仍有一些差别。

首先，需要澄清 Python 的基本执行规则不会由于 `import asyncio` 而改变，仅有当执行 `asyncio.run()` 时，才会启动事件循环，并将 `func` 作为协程加入到就绪队列。仅当所有任务都终结，执行流才会从 `run()` 中跳出。

事件循环主要包括

- timer：如果就绪队列还有目标，设置超时值为 0；否则设置为等待距离最近定时器到期的时长。

- poll：读取所有就绪的 IO，没有就绪对象则阻塞，考虑超时。

- schedule：将就绪的 IO 任务和回调加入到就绪队列。

- execute：执行就绪队列的所有回调。

`run()` 传入 worker 函数，该函数将被置入就绪队列，然后 execute 会执行推进主函数。

```python
import asyncio

async def handle(reader, writer):
    await log("CONNECT")
    async for data in reader:            # 逐条读客户端消息
        await log(f"ECHO {data}")
        writer.write(data)
        await writer.drain()             # 等发送缓冲排空
    await log("DISCONNECT")

async def heartbeat():
    while True:
        await asyncio.sleep(5)           # 注册 5 秒定时器后挂起
        await log("SERVER ALIVE")

async def main():
    asyncio.create_task(heartbeat())
    async with await asyncio.start_server(handle, port=3000) as server:
        await server.serve_forever()

asyncio.run(main())
```

以上述 Socket 服务器为例，`serve_forever()` 会总是拉起 poll 请求 socket 文件。当成功连接，回调函数被加入就绪队列，然后回调函数也将执行回调 handle。得益于 timer 的 timeout，server 的 poll 不会一直阻塞，会在定时器到期时停止阻塞并允许 heartbeat 执行。

由 `async` 指明的函数被称作协程，协程可以被转化为一个任务，任务可以在事件队列中被执行。

```python
async def f1():
    return 42

t = asyncio.create_task(f1())
```
使用 `create_task(func)`，指定的协程会被包装为任务投入就绪队列，队列在合适时会执行任务。

类比 JS/TS 的 Promise，任务的返回值是一个 future 对象，其可能为四种状态，pending, done with result, done with exception, cancelled。与 Promise 类似，手动添加回调函数和 await 挂起都是获取就绪结果的方案。

```python
import asyncio

# 模拟的高耗时操作
async def fetch(name: str, delay: float) -> str:
    await asyncio.sleep(delay)
    return f"{name} 完成"

def on_done(task: asyncio.Task):
    if task.cancelled():
        print("[回调] 任务被取消")
    elif task.exception():
        print(f"[回调] 失败: {task.exception()!r}")
    else:
        print(f"[回调] {task.result()}")

async def main():
    t = asyncio.create_task(fetch("下载A", 1.0))
    # 添加回调获取信息
    t.add_done_callback(on_done)

    await asyncio.sleep(0.5)
    print("该操作不会被下载 A 阻塞")

    # 挂起直到信息返回
    r = await t
    print(f"[await] {r}")

asyncio.run(main())
```

注意，Python 不像 NodeJS 一样，自动将高延迟 IO 发配到 libuv 线程池，该步骤需要手动执行。许多的 Python IO 库在设计之初即为非阻塞操作，如 `aiofiles`，但是针对无法非阻塞化的目标，需要手动投入线程池。

```python
import asyncio, time
from concurrent.futures import ThreadPoolExecutor

# 模拟长延迟阻塞
# time.sleep 不被事件循环的 timer 考虑到 timeout，所以该代码会切实卡住循环一秒钟
def blocking_work(x: int) -> int:
    time.sleep(1)
    return x * x

async def main():
    loop = asyncio.get_running_loop()
    pool = ThreadPoolExecutor(max_workers=4)

    # 使用 await 挂起并将目标置入线程池，直到执行完毕
    r = await loop.run_in_executor(pool, blocking_work, 7)
    print(f"[await] {r}")

    # 将线程池提交打包为 future，并添加回调
    af = asyncio.wrap_future(pool.submit(blocking_work, 5))
    af.add_done_callback(lambda f: print(f"[循环回调] {f.result()}"))

    await asyncio.sleep(2)
    pool.shutdown()

asyncio.run(main())
```

=== Linux 终端工作流

终端的概念存在已久，在计算机发明之初，要将信息输入计算机，人们依靠电传打字机（Teletype）通过串口链接到计算机设备以输入命令，并在打印的纸带上查看设备输出结果。

电传打字机作为终端输入的象征，在命名上被 Linux 系统所采纳。现代 Linux 系统将将终端维护为终端设备，位于其文件目录的 `/dev/tty*`，这些设备接受标准输入，并提供标准输出，充当用户的操作接口。

当用户在输入设备（如键盘）上输入内容，输入设备将通过如总线的传输渠道将输入信息传递给主板，引起主板触发系统中断。内核中键盘的驱动程序提供中断处理函数，并将键盘的内容进行行规程处理#footnote[行规程是一种输入信息从输入设备到驱动程序的转义处理，例如按下退格键会被解读为删除缓冲区字符操作。]（Line Discipline）；处理后的信息（即用户指令）将被输入到 TTY 设备，以供终端执行。

与此同时，内核中的显卡驱动程序将读取终端设备的输出，输出内容经处理，将被转化为图像信息写入显卡 FrameBuffer 显存，显卡再通过扫描显存将数据通过 HDMI 或 DP 线缆输送到显示器，设备即可显示画面。

==== 关键终端设备

- `/dev/tty0`
  当前用户正在使用中的终端设备，对该设备进行 `echo` 写入将会在当前终端中看到自己写入的内容

- `/dev/tty[1-6]`
  系统提供的 6 个虚拟终端设备，每个设备都是一个独立工作的终端。

- `/dev/ttyUSB*`
  通过 USB 总线链接的其它终端设备，例如另一台提供终端的计算机，或者正常工作中的 CH340，等等。

- `/dev/pts/N`
  通过如 telnet，SSH 等虚拟终端协议创建的虚拟终端设备，用于远程主机对本设备终端的访问。

==== 控制符、管道符、重定向符

控制符指的是控制命令执行流程和顺序的符号

#align(center)[
  #block(
    inset: 8pt,
    radius: 6pt,
    table(
      columns: (1fr, 1fr),
      align: center,
      table.header(
        [#text(weight: "bold")[控制符]],
        [#text(weight: "bold")[作用]], 
      ),
      [;], [被分号分隔的各个命令将依次执行],
      [&& ||], [被分号分隔的各个命令将依次执行，且具有短路作用],
      [&], [命令末尾放置将使得指定进程运行在后台],
      [() {}], [被 () 括起的命令将被移动到新的 Shell 中执行，{} 括起的命令将在这个 Shell 中成组执行。]
    )
  )
]

管道符，即 `|`，可以将其左方命令的标准输出作为右方命令的标准输入。

重定向符则可用于操作文件，将内容在文件和标准流之间传输

#align(center)[
  #block(
    inset: 8pt,
    radius: 6pt,
    table(
      columns: (1fr, 1fr),
      align: center,
      table.header(
        [#text(weight: "bold")[重定向符]],
        [#text(weight: "bold")[作用]], 
      ),
      [< << <<<], [从右方目标读入文件所有内容/多行文本/单行字符串输入左方],
      [> >>], [从左方目标读入内容写入/追加到右方文件],
    )
  )
]
在符号前加上数字 `0` `1` `2` 可以指定令某类型的内容（标准输入/正常输出/错误输出）进行传输。

读取多行文本时，有必要取一个自定义符号，以标记多行文本的终结，一般使用 `EOF`

```sh
cat << EOF
内容第一行
内容第二行
EOF
```

可以采用诸如 `2>&1` 的形式，将错误输出的内容也重定向到正常输出，统一处理。

==== 终端内容的过滤器家族

终端的工作一般遵循：获取 stdin，对信息进行处理，然后输出 stdout 的三步流程。以下常用终端工具可以在这些流程方面起到帮助

- `read`
```sh
read -p "Enter your name: " name
```
read 将读取一行 stdin 输入并存储到变量中

- `printf`
```sh
printf "%s %d\n" "name" 42
```
printf 将按照格式符输出字符串

- `cat`
cat 意为 concatenate，其接受多个文件参数和 stdin，并将它们拼合后输出为 stdout。该命令也可以用于中转输入输出内容。
```sh
cat a.txt b.txt > all.txt
cat > script.sh << 'EOF'
#!/bin/bash
echo "hello"
EOF
```

- `head` 和 `tail`
这两个命令可以从 stdin 中取得头部或尾部几行，输出到 stdout
```sh
head -n 20 file.txt
tail -n 20 file.txt
```

- `wc`
wc 意为 word count，接受一个文件作为输入，并返回该文件的行数、单词数、字节数和文件名。

- `sort`
sort 接收文件或 stdin 作为输入，将会对文件进行按照行的重排序
```sh
sort -t: -k3 -n /etc/passwd # 以:分隔，按第3字段数值排序
```

- `uniq`
uniq 接收文件或 stdin 作为输入，将会去除相邻重复行，或可使用参数显示重复的行数
```sh
uniq file.txt               # 去除相邻重复行
uniq -c file.txt            # 显示每行重复次数
uniq -w 5 file.txt          # 只比较前 5 个字符
```

- `grep`
grep 接收文件或 stdin 作为输入，指定单词，将在内容中寻找匹配该单词的内容
```sh
grep "pattern" file
grep -f keywords.txt bigfile.txt # 从文件读模式
grep -e "error" -e "warning" -e "fatal" log.txt # 多模式 OR
```

- `sed`
sed 意为 stream editor，可以对输入进行多项用户自定义的处理操作
```sh
sed 's/old/new/' file   # 每行替换第一个 old 为 new
```


- `xargs`
xargs 将从 stdin 读取内容并将其作为参数传递给后续命令
```sh
echo "file1.txt file2.txt" | xargs cat          # cat file1.txt file2.txt
find . -name "*.log" | xargs rm                  # 删除找到的文件
```

- `tee`
tee 将从 stdin 获取输入，将输入写入传入文件参数的同时，将内容同时输出到 stdout，起到同时向文件和输出写的作用。
```sh
make 2>&1 | tee build.log       # 编译输出同时显示并保存
tee file1 file2                 # 在两个文件中复制内容 
```

==== 使用 tmux 管理终端

tmux 是一个终端复用器，可以在单个终端窗口中创建多个会话，并在会话之间切换。tmux 可以在终端窗口关闭后继续运行，并且可以在多个终端窗口中共享同一个会话。

tmux 的基本操作如下：
- `tmux new -s session_name` 创建一个新的会话
- `tmux attach -t session_name` 连接到一个已存在的会话
- `tmux ls` 列出所有会话

- `tmux kill-session -t session_name` 杀死一个会话
- `tmux switch -t session_name` 切换到一个会话

在 tmux 中，可以使用以下快捷键进行操作
- `Ctrl + b` 进入 tmux 命令模式
- `d` 分离出当前会话
- `s` 列出所有会话

- `c` 创建一个新的窗口
- `w` 列出所有窗口
- `&` 删除当前窗口

- `%` 纵向分割当前窗口
- `"` 横向分割当前窗口

- `z` 暂时全屏/恢复当前窗口
- `x` 关闭当前窗口

- `[` 在当前窗口进入滚屏模式，按下 `q` 退出

==== 在终端中确认系统基本信息

===== 内核版本

```sh
root@lubancat:~# lsb_release -a
No LSB modules are available.
Distributor ID: Debian
Description:    Debian GNU/Linux 10 (buster)
Release:        10
Codename:       buster
root@lubancat:~# hostnamectl
   Static hostname: lubancat
         Icon name: computer
        Machine ID: 031ed1f58e49423da35c647bbcf5eeff
           Boot ID: 8630b72e80014a30b9837e56e791c460
  Operating System: Debian GNU/Linux 10 (buster)
            Kernel: Linux 4.19.232
      Architecture: arm64
```

===== 驱动信息

可以通过读取 `/proc/config.gz` 来检查内核编译时的驱动配置
```sh
zcat /proc/config.gz
```

例如查询 USB 串口设备驱动的编译情况
```sh
zcat /proc/config.gz | grep -E "USB_SERIAL|CH341|USB_ACM"
```

`/proc` 目录是一个伪文件系统，提供诸多和内核数据结构的接口。

===== 用户信息

对于系统中的用户，可以使用 `usermod` 来更改其信息（作为 root）
```sh
# 将 oldname 用户更名为 newname 并迁移 /home/oldname 到 /home/newname
usermod -l newname -d /home/newname -m oldname
# 将用户 alice 加入到 sudo 组中
usermod -aG sudo alice
```

可以使用 `useradd` 来添加新用户
```sh
useradd -m -s /bin/bash bob
passwd bob
```

使用 `passwd` 来更改指定用户的密码
```sh
passwd charlie
```

==== 在终端中操作进程

===== 查询进程
- `htop`

  `htop` 允许用户实时查看 CPU、内存的使用情况和系统中正在运行的进程；

- `sar`

  `sar` 可以监控系统的性能指标，如 CPU 使用率、内存使用率、磁盘 IO 等；除实时调用，其也可以查看历史性能数据；

- `lsof`

  `lsof` 可以查看系统中打开的文件和对应的进程信息；

  ```sh
  lsof -i [option] # 查看与网络相关的打开文件，option 可以是端口号或协议类型
  lsof -p [pid] # 查看指定进程打开的文件
  lsof -u [user] # 查看指定用户打开的文件
  ```

===== 服务管理器和系统守护进程

systemd 是现代 Linux 系统的服务管理器，是内核启动运行的首个进程（PID = 1）。

守护进程是值一系列在后台长期运行且无需控制终端的进程，如 `sshd`。所有的守护进程都受到 `systemd` 管理，`systemd` 自己也是一个守护进程。

====== systemctl

`systemctl` 是一个命令行工具，用于控制 `systemd` 以管理其它的系统守护进程。常用的管理命令如下
```sh
# 控制
sudo systemctl start [服务名]
sudo systemctl stop [服务名]
sudo systemctl restart [服务名]
sudo systemctl reload [服务名]

# 查询
systemctl status [服务名]

# 启停
sudo systemctl enable [服务名]
sudo systemctl disable [服务名]
systemctl is-enabled [服务名]
```

在系统启动时启动的守护进程由一系列单元文件 `*.service` 定义，单元文件一般存放在 `/etc/systemd/system`（管理员定义） 或 `/usr/lib/systemd/system`（软件包定义）。一个典型的 Service 文件模板如下
```ini
[Unit]
Description=说明文本
Documentation=文档链接

# 服务在什么服务激活完成后启动
After=network-online.target
Wants=network-online.target

[Service]
# 启动成功模型
Type=simple

# 服务用户与组
User=用户
Group=用户组

# 工作目录
WorkingDirectory=/path/to/workingdir

# 启动时执行命令
ExecStart=/usr/bin/python3 /opt/myapp/server.py
# 重载时执行命令
ExecReload=/bin/kill -HUP $MAINPID

# 重启策略
Restart=on-failure
RestartSec=5s

# 最大打开文件/套接字数量
LimitNOFILE=65536
# 禁止提权
NoNewPrivileges=true

# 日志与标准输入输出目标
StandardOutput=journal
StandardError=journal

Environment="VAR1=value1"
Environment="VAR2=value2"

[Install]
# 服务在哪个运行级别启动（如在多用户命令行启动时启用）
WantedBy=multi-user.target
```

以下命令可以令 `systemd` 重载单元文件，新加载的单元文件对应的进程需要手动启动
```sh
sudo systemctl daemon-reload
```

此外，可以用 `systemctl` 开关机或挂起休眠
```sh
sudo systemctl poweroff
sudo systemctl reboot

# 挂起
sudo systemctl suspend
# 休眠
sudo systemctl hibernate
```

还有一点，`systemctl` 可以切换系统的运行级别，在桌面模式、终端模式以及安全模式等切换
```sh
systemctl get-default
sudo systemctl set-default [目标名]
sudo systemctl isolate [目标名]
```

- graphical.target： 图形界面模式
- multi-user.target： 多用户文本模式
- rescue.target： 救援模式
- emergency.target： 紧急模式

====== journalctl

```ini
# 日志与标准输入输出目标
StandardOutput=journal
StandardError=journal
```

未特别指明输出位置的 daemon，其标准输出总会重定向到 journalctl 工具，可以利用该工具查看守护进程的情况
```sh
journalctl -u nginx.service
```

====== networkctl

networkctl 命令是 systemd-networkd 的一个命令行工具，用于查询网络连接的状态。它可以显示所有连接的状态，也可以显示指定接口的状态。

查询状态
```sh
networkctl list
```

重新阅读配置文件
```sh
sudo systemctl restart systemd-networkd
```

由 systemd-networkd 进行网络配置的网络配置文件位于 `/etc/systemd/network`

```ini
[Match]
Name=enp2s0

[Network]
DHCP=yes
```

```ini
[Match]
Name=enp2s0

[Network]
Address=192.168.1.100/24
Gateway=192.168.1.1
DNS=8.8.8.8
# 当有 Domains=~. 字段时，域名查询将优先通过该字段
Domains=~.
```

有多个网卡设备时，要指定流量通过优先级，使用 `RouteMetric`，字段越小优先级越大，仅在一些新版本内核上有
```ini
[DHCPv4]
RouteMetric=300
# 当有 UseDNS 时，手动设置的 DNS 地址将优先生效
UseDNS=yes
```

systemd-networkd 可以配置某设备为 DHCPv4 Server
```ini
[Match]
Name=eth1

[Network]
Address=192.168.137.1/24
DHCPServer=yes
IPv6AcceptRA=no

[Link]
RequiredForOnline=no

[DHCPServer]
# 指定地址池
# 此处为 192.168.137.100~199（相对接口地址的偏移+数量）
PoolOffset=99
PoolSize=100
DefaultLeaseTimeSec=43200
MaxLeaseTimeSec=43200

# 按 MAC 锁定设备并分配指定地址（需要 Ubuntu 22.10+ 或 Debian 12+）
DHCPServerStaticLease=5a:5a:02:7f:ba:ad 192.168.137.50

# 网关通告默认开启
# 这表明本机无 DNS
EmitDNS=no
```

可以通过
```sh
man systemd.network
```
来查找可用的字段。

有时，当 NetworkManager 被关闭，而 networkd 又没有显示指定某设备的管理规则，则设备会被弃置。

====== dnsmasq

DNS 系统是将域名和 IP 相互映射的数据库，使用 TCP 与 UDP 协议，默认端口为 53

dnsmasq 可以在设备上运行一个 DNS 服务器，可以使用 `sudo apt install dnsmasq` 进行安装，其配置文件位于 `/etc/dnsmasq.conf`

```ini
# 指定设备
interface=enp2s0
bind-interfaces

# 解析指定域名地址
address=/peiranluo.com/192.168.1.100
address=/www.peiranluo.com/192.168.1.100

# 添加其它 DNS 服务器
server=8.8.8.8
server=114.114.114.114
```

`systemd-resolved` 服务默认占用 53 端口。要启用 `dnsmasq`，必须关闭该服务
```sh
sudo systemctl stop systemd-resolved
sudo systemctl disable systemd-resolved
```

位于 `/etc/resolv.conf` 的配置文件用于定义本机上的 DNS 客户端行为，关闭该服务后应当确认其完好，可以将其指向本机的 `dnsmasq` 服务，继承本机的 DNS 服务器配置
```ini
nameserver 127.0.0.1
```

可以使用 `nslookup` 来在 DNS 服务器上查询域名的 IP 地址
```sh
nslookup www.bing.com 8.8.8.8
```

====== isc-dhcp-server

DHCP 是一种动态主机配置协议，用于自动分配 IP 地址和其他网络配置信息。

DHCP 服务端占据 67 端口，DHCP 客户端占据 68 端口。DHCP 服务器可以使用 `sudo apt install isc-dhcp-server` 进行安装，其配置文件位于 `/etc/dhcp/dhcpd.conf`

```ini
authoritative;

subnet 192.168.56.0 netmask 255.255.255.0 {
  range 192.168.56.20 192.168.56.120;
  option routers 192.168.56.4;
}
```

==== 在终端中进行版本管理

当然是使用 git

工作区，暂存区，版本库。

add, commit, reset
- 对于 git reset，--soft [--mixed] --hard <commit>，它们移动 HEAD 指针到目标，但在暂存区，工作目录的重置上有差别。
- --mixed 会将文件的暂存区状态变为提交时的状态，所有的工作区改动都被视作未提交。
- --hard 会重置一切。

log, reflog
- 查看日志

remote, push, fetch, pull
- 远程

stash
- 创建快照

branch, checkout, merge
- git branch; git branch -d
- git checkout <分支>; git checkout -- <文件>
- git merge

rebase
- 变基，当默认 merge 时，从某支线的 B merge 到主线 A 得到 C，C 具有两个父节点，所以合并图包含菱形。
- rebase 选项将会寻找两条线的共同父节点 M，然后将支线直到 M 之前的所有提交全部嫁接到 A 后，然后 HEAD 指向 B。所有的冲突都需要合并。
- 会用于你的 feature 同步前进的 main 时（git rebase origin/main; git rebase main（位于 feature 上））
- git rebase -i 启用交互式变基。

cherry-pick
- 选择性地将某些提交应用到当前分支上。
git checkout master;
git cherry-pick f;

tag
- git tag 创建标签

==== 在终端中检查网络通信

===== 检查 SSH 终端

SSH是一种网络协议，用于计算机之间的加密登录。Ubuntu 上用于主持 SSH 服务的进程为 `ssh`，由 `openssh-server` 包提供。

```sh
systemctl status ssh
```

正常运行的服务应当监听 22 端口。

```sh
root@lubancat:~# sudo ss -tlnp | grep :22
LISTEN    0         0                  0.0.0.0:22               0.0.0.0:*        users:(("sshd",pid=1702,fd=3))
LISTEN    0         0                        *:22                     *:*        users:(("sshd",pid=1702,fd=4))
```

===== curl：请求网络资源

curl（Client URL）支持通过包含 HTTP、HTTPS、FTP、SFTP 在内的绝大部分网络通信传输层协议来进行数据传输。它需要一个 URL 地址#footnote[URL（Uniform Resource Locator，统一资源定位符）是互联网中每个资源的唯一标识，它告诉浏览器如何定位和访问网页、图片、视频或其他在线资源。]指明资源位置。

例如请求指定网站的内容
```sh
curl http://www.baidu.com
```

从指定 URL 下载文件，与 FTP 服务器交互
```sh
curl -O https://example.com/file.zip          # 下载
curl -u user:pass ftp://host/file             # FTP 下载
curl -T localfile ftp://host/dir/             # FTP 上传
```

发送 POST 或者 GET 请求到网站，附带消息头#footnote[GET 是一种附带在 URL 上的请求方法，用于向服务器以 HTTP 为传输协议请求信息。POST 是一种放置于 HTTP 正文中的请求方法，一般用于提交数据并发起请求的场合。]
```sh
# POST
curl -d "name=John" https://example.com
# GET
curl -G -d "q=keyword" https://search.com
# Header
curl -H "Content-Type: application/json" https://api.com
```

保存到文件
```sh
curl -o output.html http://info.cern.ch/
```

查看细节过程
```sh
curl -v http://info.cern.ch/
```

指定网络设备发起并接受流量
```sh
sudo curl --interface 'if!wwan0' --connect-timeout 10 -v http://223.5.5.5
```

===== ping：发送 ICMP 回显请求

ping 将向目标主机发送 ICMP 回显请求，并接收回显应答来判断网络是否可达。被测试的目标可以是 IPv4 地址，也可以是域名（若网络中有 DNS 服务器可以解析）。

ICMP 指的是互联网控制报文协议，是 IP 协议的一部分；其不直接传递信息，而是通过发送和接收控制消息，如网络是否通畅、主机是否可达、路由是否可用等信息帮助网络管理员维护网络的正常运行。由于其是网络层协议，故没有特定的端口号绑定。

```sh
ping 192.168.50.1
```
可以通过 `-c` 参数指定发送数据包数量，`-i` 指定发送间隔秒数。`-I` 指定发送接口设备（如 `eth0`）。

如果需要探测全网段的存活情况，也可以使用 `nmap`
```sh
nmap -sn 192.168.1.0/24
```

===== ip：管理网络接口与路由

ip 是网络配置工具，可以操作网络接口、IP 地址、路由表、ARP 缓存。

要操作网络接口，可以使用
```sh
ip link show
ip link set eth0 up
ip link set eth0 down
```

要查看设备分配的 IP 地址
```sh
ip addr show.
ip addr show eth0
```

要为设备添加/删除 IP 地址
```sh
ip addr add 192.168.0.10/24 dev eth0
ip addr del 192.168.0.10/24 dev eth0
```

路由指的是数据包在网络中选择通过从源地址运行到目标地址的路径，路由规则是匹配并发配数据包到某个具体行动路径的规则。

总的来说，针对指定 IP 地址的数据包，设备会将 IP 地址与路由表中的规则按照优先级进行匹配，匹配成功的规则，数据包将会发送到规则指定的设备上；若所有规则匹配失败，那么数据将被按照默认规则转发。

要查看设备的路由表，输入
```sh
ip rule
```

典型情况下，路由表具有多张
```sh
0:      from all lookup local
32766:  from all lookup main
32767:  from all lookup default
```

`local` 表是优先级最高的表，可以使用 `ip route show table local` 查看
```sh
local 127.0.0.0/8 dev lo proto kernel scope host src 127.0.0.1 
local 127.0.0.1 dev lo proto kernel scope host src 127.0.0.1 
broadcast 127.255.255.255 dev lo proto kernel scope link src 127.0.0.1 
local 192.168.1.100 dev enp2s0 proto kernel scope host src 192.168.1.100 
broadcast 192.168.1.255 dev enp2s0 proto kernel scope link src 192.168.1.100
```
该表表明所有发向 `127.x.x.x` 的数据包都会路由到 `127.0.0.1`；向 `192.168.1.100` 发送的消息会回到 `192.168.1.100`，向 `192.168.1.255` 发送的消息会广播给 `192.168.1.0/24` 的所有设备，且消息的源地址表现为 `192.168.1.100`。

`main` 表是主规则表，由用户和系统配置文件共同决定，使用 `ip route show`
```sh
default via 192.168.1.1 dev enp2s0 proto static
192.168.1.0/24 dev enp2s0 proto kernel scope link src 192.168.1.100
```
向 `192.168.1.0/24` 网段中某设备发送的消息会通过 `enp2s0`，且消息的源地址表现为 `192.168.1.100`。

所有未匹配的，例如发送到互联网服务器的消息，通过默认路由会发送到 `192.168.1.1`，在这个示例中是路由器设备，即网关。路由器会进一步进行 NAT 将消息发送到互联网。

要人工操作路由表，以指明流量流向，可以执行
```sh
ip route add default via 192.168.1.1
ip route add default via 192.168.10.1 dev eth0 metric 500
ip route del default
```

等价地，可以使用 `[Route]` 标签编辑 `systemd-networkd` 的网络配置文件
```sh
[Route]
Destination=10.0.0.0/8
Gateway=192.168.1.254
Metric=100
```

ARP 协议是获取对应当前局域网中 IP 地址的 MAC 地址的协议，当要通过 IP 访问指定设备时，首先通过查表来获取设备的 MAC 地址；若没有，那么 ARP 数据包将广播给所有连接的主机，以寻求帮助来获取指定设备的 MAC 地址，当某一设备的 IP 地址符合请求，那么 ARP 回传数据包将包含该设备的 MAC 地址。

要查看 ARP 表以观察邻居，可以使用。
```sh
ip neigh show
```

===== dig 与 nslookup：检查 DNS 解析

dig 与 nslookup 用于检查 DNS 解析是否可用

```sh
sudo apt update && sudo apt install dnsutils
```

常用的命令格式为
```sh
nslookup www.bing.com 8.8.8.8
dig @8.8.8.8 www.baidu.com +short +time=2 +tries=1
```

===== traceroute：检查到达目标的途径链路

```sh
traceroute -n -I 8.8.8.8
```

检查从本机到 `8.8.8.8` 的 DNS 服务器途径了哪些设备，`-n` 参数指明不将途径的 IP 解析为域名，`-I` 指明采用 ICMP 协议探测，默认采用 UDP 协议。

===== ss：查看套接字统计信息

针对本设备上建立的所有套接字，查看它们可以使用以下命令
```sh
ss -tulnp
```
这将显示它们的本地地址和对方地址，同时展示具体端口号和进程号。

```sh
ss -s
```
显示所有 Socket 连接的统计信息。

查询谁占用了指定端口，可以使用 `lsof`
```sh
lsof -nP -i :8080
```

===== nmap：执行网络刺探

nmap 是一个工具套件，用于执行各类网络刺探操作，主要包含

- `nmap`
  探测，用于执行主机发现，端口扫描

执行 ARP Ping 探测存活设备
```sh
nmap -sn 192.168.1.0/24
```

从文件读 IP 目标，排除指定目标，执行 ARP Ping
```sh
nmap -sn -iL targets.txt --exclude 192.168.1.1,192.168.1.254
```

探测指定主机的 100 个常用端口#footnote[常用端口查看：https://www.abtool.cn/port]
```sh
nmap -F 192.168.1.10
```

探测指定主机的指定端口
```sh
nmap -p 22,80,443,3306,8080 192.168.1.0/24
```

使用指定的协议（与指定的参数）探测指定端口
```sh
nmap --script http-headers,http-title,http-enum -p80 192.168.1.10
nmap --script http-get --script-args http-get.path=/admin/ -p80 host
```

使用 UDP 探测
```sh
nmap -sU --top-ports 50 --max-retries 1 192.168.1.10
```

- `ncat`
  连接，主动对目标建立 TCP，UDP，TLS 等协议的连接，并收发数据

对指定端口建立 TCP 连接，然后在终端键入数据发送
```sh
ncat -v 192.168.1.10 8080
```

发送 HTTP 请求
```sh
ncat 192.168.1.10 80
  GET / HTTP/1.1
  Host: 192.168.1.10
```

对指定端口准备 UDP 数据传输
```sh
ncat -u -v 192.168.1.10 161
```

对指定端口建立 TLS 连接，然后在终端键入数据发送
```sh
ncat --ssl -v 192.168.1.10 443
```

在指定端口上进行聆听
```sh
ncat -l 9999 --keep-open --chat
```

可以用管道符向 `ncat` 输入数据，例如输入以下 HEX 到 `192.168.1.10:9999`
```sh
echo '00010203deadbeef' | xxd -r -p | ncat 192.168.1.10 9999
```

重定向符也可以从文件读取传输数据
```sh
ncat --send-only host port < payload.bin
```

- `nping`
  构造报文以构造精细试探包

- `ndiff`
  呈现扫描结果

===== tcpdump：监视网络数据流

`tcpdump` 是一个网络监视与数据包分析工具，可以捕获和分析网络流量，其命令格式为

```sh
tcpdump [设备与方向] [控制选项] [输出格式] {其它杂项} [过滤器]
```
其中过滤器部分最为重要，其选择我们关心的数据包，采用的是一门称作 BPF（Berkeley Packet Filter）的表达式语言，表达式将会由 libpcap 编译为具体的过滤格式。

- 设备与方向

tcpdump 可以监听任何可用的内核注册的网络设备，包含诸如 `enp2s0` 的物理设备，`lo` `any` 这类由系统规则注册的虚拟设备，以及像 `bluetooth-monitor` 这样的内核和服务之间的虚拟通信链路，使用以下命令列出所有可用的设备
```sh
tcpdump -D
```

然后，使用参数组 `-i <iface>`，与 `-Q in|out|inout` 来指定仅抓包具体设备的具体方向。

- 控制选项

参数 `-c <n>` 会令进程在 `n` 个数据包被收集后自动结束。

在 tcpdump 命令前方加入 `timeout <seconds>` 以限制抓包的进行时间#footnote[timeout 并非 tcpdump 的参数，是 Linux 的内置命令，在一定时间后终结如果还在运行的后续命令。]。

- 输出格式

参数 `-n` 会令 tcpdump 不进行 DNS 解析，而是直接输出 IP 地址。

参数 `-nn` 不仅不解析 DNS，还不会解析数据包的端口。

参数 `-t` 会去除时间戳。参数 `-ttt` 会指明相邻两个包的间隔。

参数 `-e` 会附带设备的 MAC 地址。

参数 `-q` 会精简输出，协议的具体摘要会更短。

参数 `-v` 会详细输出，例如可以看见数据包的 IP 头，展示其长度。

- 过滤器

过滤器的表达式主要包含以下部分与使用逻辑符号 `and` `or` `not` 建立的连接关系
```
[proto] [dir] [type]
```

proto 指代过滤的协议，如 `arp` `tcp` 等等；

dir 指明数据流方向，如 `src`（来源于） `dst`（到达于），紧接着需要有 type 标签指定来或去的地址类型，如 `host`（主机地址） `net`（网段地址） `port <n>`（端口）。

一个典型的合法表达式是 `'not arp and not (port 5353 or port 1900 or port 137)' and host 10.0.0.1`。

以下包含若干 tcpdump 的使用案例

在 eth0 设备上抓包，同时排除 22 SSH 端口
```sh
sudo tcpdump -i eth0 -nn not port 22
```

分析指定 Host 上的 TCP 数据流
```sh
sudo tcpdump -ni wwan0 'tcp and host 223.5.5.5'
```

分析指定网络设备的指定数据流
```sh
sudo timeout 12 tcpdump -ni wwan0 tcp &
```

```sh
sudo tcpdump -i eth1 -nn -e -v
```

例：从其他设备抓取得到 ARP 请求如下：
```sh
22:29:22.400482 5a:5a:02:7f:ba:ad > ff:ff:ff:ff:ff:ff, ethertype ARP (0x0806), length 60: Ethernet (len 6), IPv4 (len 4), Request who-has 192.168.0.1 tell 192.168.0.114, length 46
```
表明该设备正在以 `192.168.0.114` 请求网关 `192.168.0.1` 的地址。

例：从其它设备抓取得到 DHCP Discovery 请求如下：
```sh
0.0.0.0.68 > 255.255.255.255.67: BOOTP/DHCP, Request from 5a:5a:02:7f:ba:ad, length 300, xid 0xdd4dbc72, secs 3, Flags [none]
      Client-Ethernet-Address 5a:5a:02:7f:ba:ad
      Vendor-rfc1048 Extensions
        Magic Cookie 0x63825363
        DHCP-Message Option 53, length 1: Discover
        Client-ID Option 61, length 7: ether 5a:5a:02:7f:ba:ad
        MSZ Option 57, length 2: 576
        Parameter-Request Option 55, length 7:
          Subnet-Mask, Default-Gateway, Domain-Name-Server, Hostname
          Domain-Name, BR, NTP
        Vendor-Class Option 60, length 12: "udhcp 1.26.2"
        Hostname Option 12, length 5: "IPCAM"
```
表明该设备正在作为 DHCP 客户端，以 Option = 53（即 Discovery Mode）搜索对面的 DHCP 服务器。

例：抓取到
```sh
08:32:05.750927 IP 192.168.50.1.39152 > 192.168.50.99.22: Flags [.], ack 1772, win 252, length 0
08:32:05.853971 IP 192.168.50.99.22 > 192.168.50.1.39152: Flags [P.], seq 1772:2032, ack 1, win 501, length 260
```
这是正常的设备数据交换过程，从 `192.168.50.1` 的临时端口 `39152` 向目标 `192.168.50.99.22` 发起了 SSH 连接，Flags [P.] 表明这是个要转交给应用层的数据包，win 表明接收窗口长度，length 表明包体长度。

例：从 VPS 主持的 Mosquitto 服务开放在 8883 端口，有抓包
```sh
root@iZ2vchdaw3qhsyl3gtp75jZ:~# sudo tcpdump -nn port 8883
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on eth0, link-type EN10MB (Ethernet), snapshot length 262144 bytes
11:59:08.715767 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 118037037:118037347, ack 6129616, win 501, options [nop,nop,TS val 2537343527 ecr 3173676726], length 310
11:59:08.715807 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 310, win 7844, options [nop,nop,TS val 3173677004 ecr 2537343527], length 0
11:59:09.421978 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 310:437, ack 1, win 501, options [nop,nop,TS val 2537344232 ecr 3173677004], length 127
11:59:09.422021 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 437, win 7844, options [nop,nop,TS val 3173677710 ecr 2537344232], length 0
11:59:09.716663 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 437:677, ack 1, win 501, options [nop,nop,TS val 2537344527 ecr 3173677710], length 240
11:59:09.716705 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 677, win 7844, options [nop,nop,TS val 3173678005 ecr 2537344527], length 0
11:59:09.733963 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 677:1228, ack 1, win 501, options [nop,nop,TS val 2537344543 ecr 3173678005], length 551
11:59:09.733985 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 1228, win 7844, options [nop,nop,TS val 3173678022 ecr 2537344543], length 0
11:59:10.218711 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 1228:1539, ack 1, win 501, options [nop,nop,TS val 2537345028 ecr 3173678022], length 311
11:59:10.218755 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 1539, win 7844, options [nop,nop,TS val 3173678507 ecr 2537345028], length 0
11:59:10.420847 IP 124.115.173.187.25485 > 172.29.182.8.8883: Flags [P.], seq 1539:1666, ack 1, win 501, options [nop,nop,TS val 2537345231 ecr 3173678507], length 127
11:59:10.420886 IP 172.29.182.8.8883 > 124.115.173.187.25485: Flags [.], ack 1666, win 7844, options [nop,nop,TS val 3173678709 ecr 2537345231], length 0
```
抓包得到的包是 IP 协议的，为地址层协议，有较长 payload，但是不包括任何传输层协议，如 TCP。
这是因为该 MQTT 通信采用了客户端证书，而 tcpdump 面对加密数据流无法解析，故仅能捕捉到数据流，无法查看明文。

===== 关于 WSL2 的网络架构

WSL2 是 Windows 自带的 Linux 虚拟机系统，其运行在 Hyper-V 与 Windows 虚拟机平台上，其作为一台轻量级虚拟机，运行真正的 Linux 内核。

WSL2 并不能直接与 Windows 的网络设备交互，无论是虚拟机经典的 NAT 网络模式，还是 WSL2 独有的 Mirror 模式，或者是 WSL2 3.0 版本推出的 Consomme 模式，其出站流量都依靠 Windows 系统中转，具体的中转规则如下。

以经典的 NAT 模式为例，一个虚拟网卡设备 `eth0` 将会被部署在虚拟机设备上
```sh
$ ip addr show
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet 10.255.255.254/32 brd 10.255.255.254 scope global lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc mq state UP group default qlen 1000
    link/ether 00:15:5d:34:9a:6e brd ff:ff:ff:ff:ff:ff
    inet 172.28.151.241/20 brd 172.28.159.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::215:5dff:fe34:9a6e/64 scope link 
       valid_lft forever preferred_lft forever

$ ip route show
default via 172.28.144.1 dev eth0 proto kernel 
172.28.144.0/20 dev eth0 proto kernel scope link src 172.28.151.241
```
该设备具有网段 `172.28.144.0/20` 的 IP 地址，如此处的 `172.28.151.241`。

而在 Windows 端，被称作 vEthernet 的服务会提供一块虚拟适配器，可以在设备管理器中查看，名称为“vEthernet (WSL (Hyper-V 防火墙))”。这块适配器的的 IP 是 `172.x.x.1`，例如在上方的例子中是 `172.28.144.1`。

名为 Hyper-V 的服务同时将启动一台虚拟交换机，vEthernet 虚拟适配器和位于 WSL2 上的虚拟网卡设备都将连接至该虚拟交换机。同时后者会将前者设置为默认网关。

这将使得 WSL2 的出站数据包路由到 vEthernet 适配器，适配器此时将执行源地址转换（SNAT），将数据包的源地址从 `172.28.151.241` 替换为这台设备的 IP 地址，然后从设备的网络适配器（如无线网卡、以太网）发送出去。该机制同时使得外部流量不能直接访问 WSL2 的虚拟 `eth0`。

===== 扩展：使用能力更强大的 Wireshark

Wireshark 也是强大的网络监视工具，tcpdump 和 Wireshark 基于同一个引擎 libpcap，且共用同一套 BPF 过滤语法，

打开软件后列表直接列出全部接口，相当于 `tcpdump -D`，按下 Ctrl + K 也可以查看。

双击指定接口，相当于 `-i <iface>`。

抓包界面上方的文本输入框即为过滤器输入框，`inbound` 与 `outbound` 关键字相当于 `-Q in/out`。

按下 Ctrl + K 的弹窗界面中，“选项”卡可以设置抓包个数和时长，相当于 `-c` 与 `timeout`。

视图 -> 名称解析选项卡可以设置不解析 DNS 与端口，对应 `-n` `-nn`。

抓包界面默认显示精简信息，统计 -> 会话选项卡可以查看详细捕获属性。

过滤器输入框支持 BPF 语法，这点与 tcpdump 完全一致。

- 注意，通过 Ctrl + K 呼出的设备选择界面，界面下方有捕获过滤器，这个框支持 BPF 语法。与之不同的是捕获数据界面上方的输入框，那是显示过滤器，这个过滤器另有一套语法，主要区别记录在下方

- 注意，端口过滤语法需要 tcp.port == 5000，而非 port 5000

- 字符串查找采用 contains 关键字，例如 http contains "hello"

==== 在终端中传输数据和文件

===== scp

scp 指代 Secure Copy Protocol，即安全复制协议，通过 SSH 协议进行远程文件传输，运行于 22 端口上。

类似于进行文件复制的 cp 指令，scp 指明位于本地或者远程的文件与地址，进行跨设备传送

```sh
# Linux → Linux
scp /local/path/file user@l_addr:/path/to/target/
# Linux → Windows
scp /local/path/file user@w_addr:/C:/path/to/target/
# Windows → Linux
scp C:\local\path\file user@l_addr:/path/to/target/
# Windows → Windows
scp C:\local\path\file user@w_addr:/C:/path/to/target/
```

对于 SSH 开放在非 22 端口上的设备，使用 `-P` 参数
```sh
scp -P 22 /local/path/file user@l_addr:/path/to/target/
```

==== 查阅崩溃日志

`/sys/fs/pstore/` 储存 Linux 崩溃时的内核缓冲区消息（即 `dmesg`）和终端消息。

`sensors` 反映设备温度传感器的反馈温度，过高温度也可能导致硬件复位。


=== 使用 WSL2 3.0 的容器工作流

==== 准备使用 WSL2 3.0 的容器工作

WSL2 3.0 版本发布后，三个新的重要特性被引入，使得在 Windows 系统上建立高可用性的 Linux 容器工作流成为可能。

容器工作流指的是将应用程序与它的全部运行时依赖都打包为一个镜像，然后从镜像启动一整个 Linux 系统以承载它，这个被启动的实例被称作容器。项目源代码可以动态地映射到容器，类比面向对象编程的概念即为：镜像是类，容器是实例。

容器工作流将代码和环境分离管理，这使得环境的配置更加方便。仅仅使用 WSL2 Release 是做不到这一点的，因为后者实际上还是用户在手动管理一个完整的虚拟机环境，对于其中运行的项目，想要切换环境，只能使用相关工具或手动创建。

==== WSL2 3.0 的核心技术简介

准确来说，该版本引入的 `wslc.exe` 工具是一个 Docker 风格的容器 CLI，使用该工具，可以直接构建，运行与部署 Linux 容器，其也是一个完整的 Linux 开发环境，且不依赖已安装的 WSL2 Release 或者 Docker Desktop。这使得每个项目可以具备自己独立的 Linux 开发容器环境，互不冲突且调用方便。

与此同时，新引入的 Consomme 网络模式，相较于发行版的 NAT 模式通过 Hyper-V 与 vEthernet 中转流量，一个用户态进程将处理容器的 TCP/UDP 路由，并执行包含 DNS，端口以及其它网络映射。这使得容器的网络流量等同于 Windows 普通进程的流量，共享防火墙，VPN 等其它网络设置。

除此之外，virtiofs 取代 Plan 9 作为文件挂载 IO 系统，后者是一种网络请求协议，在高频文件访问下需要构造复杂的报文，前者的效率相对于后者有了较大优化。

==== 容器基本知识

镜像仓库被称作 Registry，类似于代码仓库 Repo，是集中存放镜像的服务。镜像的版本号被称作 Tag。

Dockerfile 是构建镜像的脚本，以供 `wslc.exe` 读取并执行，按照规程创建镜像，Dockerfile 有这些常用且必要的命令。

```dockerfile
# FROM 指令会以某个镜像为基础，以此进一步创建镜像
FROM python:3.12-slim

# COPY 从工作区复制源文件或路径到目标路径
COPY requirements.txt .    # 从 Windows 复制进镜像

# ENV 设置环境变量
ENV NODE_VERSION 7.2.0

# RUN 和 CMD 会在容器中执行命令
# RUN 指明的指令在镜像构建（build）时执行
# CMD 指明的指令在镜像启动（run）时执行
RUN pip install -r requirements.txt
CMD ["python", "server.py"]

# WORKDIR 指明工作目录
WORKDIR /app
```

`wslc` 提供一些常见命令以构建镜像，然后操作容器

```sh
# 从远程拉取一个镜像，如果不指定地址，镜像总是从 Docker Hub：https://hub.docker.com/ 获得
wslc image pull python:3.12-slim
# 被拉取的镜像存放在 %AppData%\Local\wslc\sessions
# 可以进行查看和清除
wslc image list
wslc image prune

# 从 Dockerfile 构建镜像，并指定镜像名为 myapp
wslc image build -t myapp .

# 从镜像启动一个容器
# -it 指明同时启用交互式终端
# --rm 指明退出时删除容器
wslc container run -it --rm python:3.12-slim bash

# 启动一个容器，并指定端口映射和卷映射
# -p 指定端口映射，表明在镜像中的端口如何映射到 Windows 上，myapp 的 8000 端口通过本机的 8080 访问（格式是宿主机：容器）
# -v 指明哪些文件与目录需要一同挂载到镜像中。
# 可以加入多个 -p -v 参数，以
wslc container run -v D:\proj:/app -p 8080:8000 myapp

# 列出可用的容器和镜像
wslc image ls
wslc container ls

# 展示事件流
wslc events

# 启动设置界面
wslc settings
```

使用 `wslc image build` 构建镜像后，镜像会被存储在 `<storagePath>\wslc\sessions\<session>\storage.vhdx` 下，`storage.vhdx` 是一个虚拟磁盘文件，这些镜像可以被 `wslc` 工具加载。

接下来，使用 `wslc container run` 准备启动镜像，作为用户，希望能够自定义容器的环境变量、端口映射、和额外挂载文件与目录到环境中（通常是开发代码）。可以使用 `-e KEY=value` `-p appPort:forwardPort` `-v D:\path:/target` 参数指定启动参数。

不必在启动时每次都手动输入参数，而是编写 `devcontainer.json` 来记录启动参数，示例如下
```json
{
  "name": "socket-lab",

  // 直接用现成镜像
  "image": "python:3.12-slim",
  // 或者从本地 dockerfile 构建
  // "build": { "dockerfile": "Dockerfile", "context": ".." },

  // 环境变量
  "containerEnv": {
    "PYTHONUNBUFFERED": "1",
    "LAB_SERVER_PORT": "8000"
  },

  // 指定端口执行转发
  "appPort": "8000:8000",
  "forwardPorts": [8000],

  "portsAttributes": {
    "8000": { "label": "Socket.IO server", "protocol": "http" }
  },

  // 挂载文件/目录
  "mounts": [
    "source=${localWorkspaceFolder}\\src\\计算机与工程知识\\计算机操作系统基本知识\\lab,target=/lab,type=bind"
  ],
  // VS Code 打开的容器内路径
  "workspaceFolder": "/workspaces/Note",

  // 生命周期钩子
  "onCreateCommand": "apt-get update && apt-get install -y netcat-openbsd",
  "postCreateCommand": "pip install -r /lab/requirements.txt",
  "postStartCommand": "echo 'container started at' $(date)", // 启动时执行命令，一般用于配置环境，不要执行持续式服务
  "postAttachCommand": "python --version" // 每次 VS Code 接入时
}
```
在 VSCode 中输入 `Ctrl + ,` 打开设置并更改 `dev.containers.dockerPath` 字段为 `wslc` ，即可使用 `wslc` 作为解释器。

然后，命令行执行命令以配置文件启动开发容器，也可以通过 VSCode GUI 界面，选择在文件夹中打开容器起到相同效果
```sh
npx @devcontainers/cli devcontainer up --workspace-folder .
```

值得一提的是，这样启动容器，`dockerfile` 中的 `CMD` 命令会被覆写为类似于 forever-sleep 的命令。这是因为，按照原 dockerfile 的设定，最后一个 CMD 指令通常用来启动服务，若服务终结，那么所有指令执行完成，容器也将被终结。在开发环境中，不希望容器因为服务停止而终结，所以本部分会被覆写。

开发环境中，完全可以由用户手动启动容器，故这不是什么大问题。

==== 关于容器的一些笔记

- 挂载与文件复制

考虑一个 dockerfile 和 devcontainer 的部分内容如下：
```dockerfile
WORKDIR /app
COPY src/ ./
```

```json
"mounts": [
  "source=${localWorkspaceFolder}/src,target=/app,type=bind"
],
```

前者将 src/ 作为文件复制到 /app，而后者将 src/ 以 bind-mount 模式挂载到 /app。

在发布版的镜像上，这么做不会存在问题，因为发布版镜像不从 devcontainer 启动，所以镜像内的文件很明显是静态复制的。但是在开发过程中，似乎两者同时生效。

实际测试的效果表明，在开发容器内或在 Windows 端修改 /app 或 /src 文件夹的内容，包括增加，删除，修改文件，所做的操作都会立刻映射到另一端上。所以实际上，最终生效的操作是挂载操作，而非简单复制。实际表现表明挂载对复制操作有覆盖作用。

此外，devcontainer 有默认挂载行为：
```json
"workspaceMount": "source=${localWorkspaceFolder},target=/workspaces/${localWorkspaceFolderBasename},type=bind"
```

文件夹下的所有内容会被自动挂载到 /workspace/ 下，且 VSCode 启动容器的默认路由也是 /workspace，也就意味着若没有自定义需求时，可以直接使用默认挂载路由。

值得一提的是，这种行为会将 .git 也挂载到容器，所以容器中也可以读取到 git 仓库。

不过由于 Windows 系统默认使用 CRLF 换行符（CR：回到行首，LF：走纸一行，`\r\n`）；而 Linux 系统使用 LF 作为换行符 `\n` ；这将使得 workspace 在一方被认为是 clean 时，另一方却由于换行符不匹配所以仍认为文件 modified。

标准解决办法是使用 `.gitattribute`，指明所有换行符归一化到 LF，同时保留 Windows 端特有文件的 CRLF 换行符不变
```attributes
# 所有文本文件在仓库中统一为 LF，检出时也保持 LF
* text=auto eol=lf

# Windows 专属脚本保留 CRLF
*.bat text eol=crlf
*.cmd text eol=crlf
*.ps1 text eol=crlf

# 二进制资源，禁止任何转换
*.png binary
*.jpg binary
*.ico binary
*.glb binary
*.gltf binary
*.wav binary
*.mp3 binary
```

- 多构建路径管理

```dockerfile
FROM node:24-slim AS dev
WORKDIR /workspaces/weirdgame
RUN apt-get update \
    && apt-get install -y --no-install-recommends git procps \
    && rm -rf /var/lib/apt/lists/*
...

FROM node:24-slim AS server
WORKDIR /app
COPY server/package.json server/package-lock.json ./
...
```

可以指明镜像的构建有多种方案，使用 `AS` 关键字做到。

在 `wslc image build` 中使用 `--target` 指明构建方案。也可以使用以下 devcontainer 参数
```json
"build": { "dockerfile": "../Dockerfile", "context": "..", "target": "dev" }
```

- 制造镜像时忽略文件与 volume 挂载方式

`.dockerignore` 文件作用于 `image build` 阶段，当镜像构建时，`Dockerfile` 将不会考虑该文件中指明目录的文件或文件夹

```exclude
**/node_modules
client/dist
.git
```

volume（分卷模式）是一种挂载方式，可以指定要挂载的一些目录为分卷模式挂载，例如
```json
"mounts": [
  "source=weirdgame-root-nm,target=${containerWorkspaceFolder}/node_modules,type=volume",
  "source=weirdgame-client-nm,target=${containerWorkspaceFolder}/client/node_modules,type=volume",
  "source=weirdgame-server-nm,target=${containerWorkspaceFolder}/server/node_modules,type=volume"
],
```
Docker 允许多个挂载路径重叠，最深路径的挂载优先。devcontainer 的默认行为是将工作区挂载在 `${containerWorkspaceFolder}`，所以这些 node_modules/ 目录都将应用 volume 模式。

当容器创建时，volume 模式将会在容器的虚拟磁盘上创建分卷，名为 `source` 字段的值，然后接下来若镜像中该目录有内容，将镜像中的内容复制到分卷。最后将容器分卷挂载到 `target` 目录下。

这使得有别于 bind-mount，volume 模式的对应目录所进行一切文件修改都不会对 Windows 系统本身产生任何影响，对文件的修改都是在容器的虚拟磁盘中完成的。

针对一些软件包依赖，如 node_modules，将它们设置在 .dockerignore 和 volume 模式挂载对应目录是好方法，因为容器一般无法使用 Windows 上的二进制，需要安装自己的软件包，同时不影响宿主机的执行环境。

- 设置容器默认安装 VSCode 扩展

```json
"customizations": {
  "vscode": {
    "extensions": ["Vue.volar", "kilocode.kilo-code"]
  }
}
```
