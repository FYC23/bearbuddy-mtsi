from openai import OpenAI
from openai import AssistantEventHandler
from typing_extensions import override
import os

OUTPUTS = []

class EventHandler(AssistantEventHandler):
    @override
    def on_text_created(self, text) -> None:
        # print(f"\nassistant > ", end="", flush=True)
        pass
    
    @override
    def on_text_delta(self, delta, snapshot):
        global OUTPUTS
        OUTPUTS.append(delta.value)
        # print(delta.value, end="", flush=True)

class TextToSpeech:
    def __init__(self, **kwargs):
        self.API_KEY = os.environ.get('OPENAI_API_KEY')      # must have API KEYs stored in env
        self.ORG_KEY = os.environ.get('OPENAI_ORG_KEY')  
        self.PROJECT = os.environ.get('OPENAI_PROJECT')

        self.INSTRUCTIONS = kwargs.get("INSTRUCTIONS", "")

        if self.INSTRUCTIONS == "": 
            with open(os.path.join(os.getcwd(), "instructions.txt"), "r", encoding="utf-8") as file:
                self.INSTRUCTIONS = file.read()

        self.client = OpenAI(api_key=self.API_KEY, organization=self.ORG_KEY, project=self.PROJECT)
        self.assistant = self.client.beta.assistants.create(
            name="Stuffed Animal",
            model="gpt-4o",
            instructions=self.INSTRUCTIONS
        )
        self.VOICE = kwargs.get("VOICE", "nova")
    
    def create_audio_file(self, text, speed=1.0, file_path=os.path.join(os.getcwd(), "output.mp3")):
        response = self.client.audio.speech.create(model="tts-1", voice=self.VOICE, input=text, speed=speed)
        response.stream_to_file(file_path)

    # def complete_task(self, task_text):
    #     self.thread = self.client.beta.threads.create()

    #     message = self.client.beta.threads.messages.create(
    #         thread_id=self.thread.id,
    #         role="user",
    #         content=task_text+"The task has just been completed."
    #     )

    def build(self, task_text):
        global OUTPUTS

        self.thread = self.client.beta.threads.create()

        message = self.client.beta.threads.messages.create(
            thread_id=self.thread.id,
            role="user",
            content=task_text
        )
        print(task_text)


    def produce(self, instructions):
        global OUTPUTS
        OUTPUTS = []
        with self.client.beta.threads.runs.stream(
            thread_id=self.thread.id,
            assistant_id=self.assistant.id,
            instructions=instructions,
            event_handler=EventHandler(),
        ) as stream: stream.until_done()
        # print(OUTPUTS)
        
        self.create_audio_file("".join(OUTPUTS))
