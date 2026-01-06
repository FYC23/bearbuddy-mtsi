import asyncio  
import websockets  
import os

async def test():  
    address = os.environ.get('AWS_SERVER_ADDRESS')
    uri = f"ws://{address}:8765" 
    async with websockets.connect(uri) as websocket:  
        await websocket.send("COMPLETE")  
        response = await websocket.recv()  
        print(f"Received: {response}")  

asyncio.run(test())
