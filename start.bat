@echo off
chcp 65001 >nul

echo 🚀 Starting History Study Buddy...

REM Start Ollama
start /b ollama serve
timeout /t 3 /nobreak >nul

REM Download model
ollama pull gemma3n:e2b

REM Kill existing process
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3001" ^| findstr "LISTENING"') do taskkill /f /pid %%a >nul 2>&1

REM Install dependencies
npm install

echo 🌍 Open: http://localhost:3001
npm run dev
