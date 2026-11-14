import socketio

sio = socketio.Client()

@sio.event
def connect():
    print('Connected to server')

@sio.event
def disconnect():
    print('Disconnected from server')

@sio.event
def message(data):
    print(f'Received from server: {data}')

if __name__ == '__main__':
    sio.connect('http://127.0.0.1:5000')
    print('已连接服务器，输入内容发送（输入 quit 退出）')
    while True:
        try:
            text = input('> ')
        except (EOFError, KeyboardInterrupt):
            break
        if text.strip().lower() == 'quit':
            break
        if text:
            sio.send(text)
    sio.disconnect()