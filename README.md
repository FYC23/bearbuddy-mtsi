# BearBuddy - Smart Habit-Building Teddy Bear

An intelligent IoT teddy bear system designed to help children aged 4-9 build healthy habits through interactive reminders and gamification. Created during M&TSI (Management & Technology Summer Institute) at the University of Pennsylvania.

## 🧸 Project Overview

BearBuddy combines an iOS app, a Raspberry Pi-powered teddy bear, and an AWS cloud server to create an engaging habit-tracking experience for young children. Parents can assign tasks through the mobile app, and the teddy bear provides friendly voice reminders and encouragement.

## 🏗️ System Architecture

```
┌─────────────┐         ┌──────────────┐         ┌──────────────────┐
│   iOS App   │◄───────►│ AWS Server   │◄───────►│  Raspberry Pi    │
│  (Parent)   │ WebSocket│   (Relay)    │ WebSocket│  (Teddy Bear)    │
└─────────────┘         └──────────────┘         └──────────────────┘
```

### Components:

1. **iOS App** - Parent control panel to manage tasks, view progress, and access bedtime stories
2. **AWS WebSocket Server** - Cloud relay server for real-time communication
3. **Raspberry Pi** - The "brain" of the teddy bear with GPIO buttons and audio output

## 📱 Features

- **Task Management**: Parents create and assign daily tasks (brushing teeth, homework, etc.)
- **Voice Reminders**: AI-generated friendly reminders from the teddy bear
- **Gamification**: Children earn stars for completing tasks
- **Story Library**: Unlock and play bedtime stories with earned stars
- **Physical Buttons**: Two GPIO buttons on teddy bear for task completion and story requests
- **Real-time Sync**: Instant communication between app and teddy bear

## 🛠️ Technology Stack

### iOS App
- **Language**: Swift
- **Framework**: SwiftUI
- **WebSocket**: Starscream library
- **AI**: OpenAI GPT-4o for conversational responses

### Raspberry Pi
- **Language**: Python 3.11
- **Hardware**: GPIO buttons (pins 8 & 10), speaker
- **Libraries**:
  - `websockets` - Real-time communication
  - `RPi.GPIO` - Physical button input
  - `pygame` - Audio playback
  - `openai` - GPT-4o & TTS-1 API

### Server
- **Platform**: AWS EC2
- **Protocol**: WebSocket (port 8765)
- **Function**: Message relay between iOS app and Raspberry Pi

## 🚀 Setup Instructions

### 1. AWS Server

```bash
cd server/
python aws_server.py
```

The server listens on `0.0.0.0:8765` and relays all messages between connected clients.

### 2. Raspberry Pi

```bash
cd raspberry-pi/
pip install -r requirements.txt

# Set environment variables
export AWS_SERVER_ADDRESS="your-aws-ip-address"
export OPENAI_API_KEY="your-openai-api-key"
export OPENAI_ORG_KEY="your-openai-org-key"
export OPENAI_PROJECT="your-openai-project"

# Run the main script
python run.py
```

**Hardware Setup:**
- Connect button to GPIO pin 8 (task completion)
- Connect button to GPIO pin 10 (story request)
- Connect speaker to audio output

### 3. iOS App

1. Open `ios-app/MTSI.xcodeproj` in Xcode
2. Update server address in `StuffedAnimal.swift` (line 69):
   ```swift
   let address = "your-aws-server-ip"
   ```
3. Build and run on your iOS device

## 📡 Message Protocol

### Task Reminder Format
```
[task description]::[instructions for AI]
```

Example:
```
Brush your teeth at 8:00 PM::Address the following to Owen, a 6 year old child.
```

### Special Commands
- `COMPLETE` - Marks the next task as complete
- `STORY` - Requests a random bedtime story
- `~[story text]` - Story content (prefixed with ~)

## ⚠️ Important Notes

### Hardcoded Values
This project was developed in **3 weeks** as a rapid prototype. Some values are hardcoded and will need to be updated for your deployment:

**iOS App (`ios-app/MTSI/StuffedAnimal.swift`, line 69):**
```swift
let address = "18.189.13.153"  // Replace with your AWS server IP
```

**Raspberry Pi Scripts:**
The following scripts read from environment variables (already configured):
- `send_complete.py` - Uses `AWS_SERVER_ADDRESS` env var
- `send_story.py` - Uses `AWS_SERVER_ADDRESS` env var
- `wait_for_complete.py` - Uses `AWS_SERVER_ADDRESS` env var
- `tts.py` - Uses `OPENAI_API_KEY`, `OPENAI_ORG_KEY`, `OPENAI_PROJECT` env vars

### Before Deployment
If you want to use this project:
1. Update the iOS app's server address in `StuffedAnimal.swift`
2. Set environment variables on your Raspberry Pi (see setup instructions above)
3. Deploy the AWS server and note its public IP address
4. Ensure your OpenAI API keys are valid and have sufficient credits

## 📚 Dependencies

See individual `requirements.txt` files in each directory.

## 🎓 Development Context

This project was developed in **3 weeks** during the M&TSI (Management & Technology Summer Institute) program at the University of Pennsylvania. The intensive timeline focused on rapid prototyping and proof-of-concept development, combining:

- **Engineering**: IoT hardware integration, real-time communication protocols, AI/ML integration
- **Design Thinking**: User research with parents and children, iterative prototyping
- **Entrepreneurship**: Market validation, business model development, pitch presentation

As a rapid prototype, the project prioritizes functionality and concept validation over production-ready code. This includes some hardcoded values and simplified architectures that would be refactored in a production environment.