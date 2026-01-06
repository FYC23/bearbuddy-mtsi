import subprocess
import os
from time import sleep
import RPi.GPIO as GPIO
from time import sleep


GPIO.setwarnings(False)
GPIO.setmode(GPIO.BOARD)

GPIO.setup(8, GPIO.IN, pull_up_down=GPIO.PUD_DOWN)
GPIO.setup(10, GPIO.IN, pull_up_down=GPIO.PUD_DOWN)

run_server = subprocess.Popen(["python", os.path.join(os.getcwd(), "wait_for_complete.py")])

with open("playingAudio.txt", "w") as f: f.write("0")
with open("restartServer.txt", "w") as f: f.write("0")

sleep(5)

# make run client script run when a key is pressed

running = True
while running:
    # key = input("Press 'c' to complete, 's' to play story, and 'q' to quit: ")
    # if key == "q": running=False
    
    with open("playingAudio.txt", "r") as f: 
        if (f.read().rstrip()=="1"): 
            sleep(5)
            continue
    
    res = False;
    with open("restartServer.txt", "r") as f:
        if (f.read().rstrip()=="1"): res=True
    if res: 
        run_server.kill()
        run_server = subprocess.Popen(["python", os.path.join(os.getcwd(), "wait_for_complete.py")])
    
    b8 = int(GPIO.input(8))
    b10 = int(GPIO.input(10))
    
    print(f"8: {b8}, 10: {b10}")
    
    
    if (b10==1 and b8==1): running=False
    elif b8==1:
        run_client = subprocess.Popen(["python", os.path.join(os.getcwd(), "send_complete.py")])
        run_client.wait()
    elif b10==1:
        run_client = subprocess.Popen(["python", os.path.join(os.getcwd(), "send_story.py")])
        run_client.wait()
    sleep(1)

run_server.kill()
