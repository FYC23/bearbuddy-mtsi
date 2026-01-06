import asyncio
import websockets

clients = set()

async def handle_connection(websocket, path):
    clients.add(websocket)
    print(f"RP SERVER -> {websocket} connected.")
    try:
        async for message in websocket:
            print(f"Received text: {message}")
            for client in clients:
                if client != websockets and client.open:
                    await client.send(message)

    except websockets.ConnectionClosed:
        print("Connection closed")
    finally:
        clients.remove(websocket)

server_address = "0.0.0.0"
start_server = websockets.serve(handle_connection, server_address, 8765)

try:
    loop = asyncio.get_event_loop()
    loop.run_until_complete(start_server)
    print(f"RP SERVER -> Server started on ws://{server_address}:8765")
    loop.run_forever()
except Exception as e:
    print(f"Server error: {e}")
finally:
    print("RP SERVER -> Server shutting down")