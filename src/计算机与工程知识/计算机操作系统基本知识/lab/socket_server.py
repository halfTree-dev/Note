import socket

HOST = '0.0.0.0'
PORT = 9000

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind((HOST, PORT))
# 没有被 accpet 的会话会进入缓冲队列。
server.listen(5)
print(f'TCP server listening on {HOST}:{PORT} ...')

while True:
    conn, addr = server.accept()
    print(f'Client connected: {addr}')
    # with conn: 将在进入代码块时执行 conn.__enter()
    # 退出代码块时执行 conn.__exit__()
    # 这里的 conn.__exit__() 对应 self.close().
    with conn:
        while True:
            # recv 阻塞直到接收到新信息
            # 当 recv 返回空字节串时，表示客户端已经关闭连接，即 EOF‘
            # TCP 作为字节流协议，不存在 length = 0 的数据报文
            data = conn.recv(1024)
            if not data:
                break
            print(f'Received message from {addr}: {data.decode("utf-8")}')
            conn.sendall('Message received'.encode('utf-8'))
    print(f'Client disconnected: {addr}')##
