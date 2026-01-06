import asyncio  
import websockets  

from tts import TextToSpeech
import pygame
from time import sleep
import os

tts = TextToSpeech()

pygame.mixer.init()

def playSound():
    pygame.mixer.music.load("output.mp3")
    pygame.mixer.music.play()
    sleep(30)
    with open("playingAudio.txt", "w") as f: f.write("0")       

async def test():  
    global tts
    address = os.environ.get('AWS_SERVER_ADDRESS')
    print(address)
    uri = f"ws://{address}:8765"  
    try:  
        async with websockets.connect(uri, open_timeout=20) as websocket:  
            while True: 
                response = await websocket.recv()  
                print(f"Received: {response}")  
                if response == "COMPLETE":  
                    print("Received complete signal.")
                elif response[0]=="~":
                    print("Received story.")
                    with open("playingAudio.txt", "w") as f: f.write("1")
                    print("Producing audio...")
                    tts.create_audio_file(response[1:], speed=0.8)
                    playSound()
                    print("RP CLIENT -> story audio produced.")
                else:
                    try:
                        text,instructions = response.split("::")        
                        print(f"Text: {text}")
                        print(f"Instructions: {instructions}")
                    
                    except:
                        # invalid message
                        print("Invalid message.")
                        continue

                    with open("playingAudio.txt", "w") as f: f.write("1")
                    print("Building...")
                    tts.build(text)
                    print("Producing audio...")
                    tts.produce(instructions)
                    playSound()

                    print("RP CLIENT -> audio produced.")

    except websockets.ConnectionClosedError as e:  
        print(f"Connection was closed with error: {e}")  
        with open("restartServer.txt", "w") as f: f.write("1")
    except Exception as e:  
        print(f"An error occurred: {e}")  

asyncio.run(test())
