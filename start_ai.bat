@echo off
setlocal

:: --- 强制覆盖环境变量，防止读取客户系统的脏数据 ---
set PORT=3080
set API_BASE=http://localhost:11434
set MODEL_NAME=deepseek-r1:8b

:: --- 启动 Ollama ---
echo Starting AI Environment...
echo.
echo Starting Ollama...
start "" ollama serve

echo Waiting for Ollama to initialize...
timeout /t 5 /nobreak >nul

:: --- 启动 AI Bridge ---
echo Starting LLM Proxy Bridge...
cd /d "%USERPROFILE%\ai-environment\llm-proxy-bridge"
:: --- 如果存在 .env，让 exe 自己去读，但上面的 set 优先级最高 ---
echo Starting AI Bridge...
start "LLM Proxy Bridge" cmd /k "ai-bridge.exe"

echo.
echo AI Environment started successfully!
echo - Ollama is running in background
echo - LLM Proxy Bridge is running in new window
echo - Bridge endpoint: http://localhost:3080/v1/chat/completions
echo.
pause
endlocal
