import socket

HOST = '127.0.0.1'
PORT = 9000

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect((HOST, PORT))
print('Connected to server')
print('输入内容发送（输入 quit 退出）')

try:
    while True:
        try:
            text = input('> ')
        except (EOFError, KeyboardInterrupt):
            break
        if text.strip().lower() == 'quit':
            break
        if text:
            client.sendall(text.encode('utf-8'))
            reply = client.recv(1024)
            if not reply:
                print('Server closed the connection')
                break
            print(f'Received from server: {reply.decode("utf-8")}')
finally:
    # close 触发四次挥手
    client.close()
    print('Disconnected from server')
