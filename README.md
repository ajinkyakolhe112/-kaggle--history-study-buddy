# 📚 History Study Buddy

Transform NCERT history into exciting roleplaying experiences! This interactive chatbot creates immersive historical scenarios that make learning engaging and memorable.

## 🎯 Project Overview

**History Study Buddy** is an AI-powered educational tool that converts NCERT history chapters into interactive roleplaying adventures. Students can experience historical periods firsthand through engaging narratives, character interactions, and decision-making scenarios.

### Key Features

- **Immersive Storytelling**: Experience history through first-person narratives
- **Interactive Scenarios**: Make decisions that shape historical outcomes
- **Multi-Character Adventures**: Interact with diverse historical figures
- **Educational Integration**: Seamlessly incorporates NCERT curriculum content
- **Global Context**: Connects Indian history with world events
- **Media Recommendations**: Suggests relevant films, games, and books

## 🚀 Quick Start

### One Command Startup (Recommended)

**macOS/Linux:**
```bash
./start.sh
```

**Windows:**
```cmd
start.bat
```

**What happens:**
- Starts Ollama AI service
- Downloads Gemma 3n model
- Installs npm packages
- Opens http://localhost:3001

### Manual Setup

**Prerequisites:**
- Node.js 18+ 
- npm or yarn
- Ollama (install from https://ollama.ai)

**Steps:**
```bash
# Clone and install
git clone git@github.com:ajinkyakolhe112/Kaalchakra-Chatbot.git
cd Kaalchakra-Chatbot
npm install

# Start Ollama
ollama serve &
ollama pull gemma3n:e2b

# Start web app
npm run dev
```

**Open:** http://localhost:3001

## 🎮 How to Use

1. **Choose a Historical Topic**: Enter any NCERT history topic (e.g., "Mauryan Empire", "Mughal Court", "Freedom Struggle")

2. **Experience the Adventure**: The AI creates an immersive scenario where you become a character from that time period

3. **Make Decisions**: Face historical dilemmas and make choices that affect the story

4. **Learn Through Play**: Absorb historical facts, concepts, and cultural context through engaging narratives

## 🏆 Kaggle Competition Entry

This project is designed for the **Google - The Gemma 3n Impact Challenge**, focusing on:

- **Educational Impact**: Revolutionizing how students learn history
- **Technical Innovation**: Using Gemma 3n for on-device AI processing
- **Accessibility**: Making quality education available offline
- **Engagement**: Transforming passive learning into active participation

## 🛠️ Technical Stack

- **Frontend**: Next.js 15, React 19, TypeScript
- **Styling**: Tailwind CSS 3
- **AI Model**: Gemma 3n (via Ollama)
- **Deployment**: Vercel-ready

## 📚 Supported Topics

- **Ancient India**: Indus Valley, Mauryan Empire, Gupta Dynasty
- **Medieval India**: Delhi Sultanate, Mughal Empire, Marathas
- **Modern India**: British Rule, Freedom Struggle, Independence
- **Cultural Heritage**: Art, Architecture, Literature, Science

## 🎯 Educational Goals

- **Engagement**: Make history exciting and memorable
- **Comprehension**: Deepen understanding through experiential learning
- **Retention**: Improve knowledge retention through storytelling
- **Critical Thinking**: Develop decision-making skills through historical scenarios
- **Global Perspective**: Connect Indian history with world events

## 🔧 Commands

```bash
# Quick start
./start.sh                    # macOS/Linux
start.bat                     # Windows

# Manual commands
npm run dev                   # Start web app
npm run build                 # Build for production
npm run start                 # Start production server
npm run clean                 # Clean build files
```

## 🐛 Common Issues

**Port 3001 in use:**
```bash
lsof -ti:3001 | xargs kill -9  # macOS/Linux
```

**Ollama not working:**
```bash
ollama serve                    # Start Ollama
ollama pull gemma3n:e2b        # Download model
```

**Styles not working:**
```bash
npm run clean && npm run build  # Rebuild
```

## 🤝 Contributing

This project is part of the Kaggle competition. For questions or collaboration, please refer to the competition guidelines.

## 📄 License

This project is created for educational purposes and the Kaggle competition.

---

**Built with ❤️ for the Google Gemma 3n Impact Challenge**
