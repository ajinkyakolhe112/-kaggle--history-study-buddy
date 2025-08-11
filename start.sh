#!/bin/bash

echo "🚀 Starting History Study Buddy..."

# Start Ollama
ollama serve &
sleep 3

# Download model if needed
ollama pull gemma3n:e2b

# Kill existing process
lsof -ti:3001 | xargs kill -9 2>/dev/null || true

# Install dependencies
npm install

echo "🌍 Open: http://localhost:3001"
npm run dev
