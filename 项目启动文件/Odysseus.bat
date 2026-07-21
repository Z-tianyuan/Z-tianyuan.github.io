@echo off
chcp 65001 >nul
set PYTHON=C:\Users\14940\odysseus\venv\Scripts\python.exe

cd /d C:\Users\14940\odysseus

echo ============================================
echo   Odysseus - Self-hosted AI Workspace
echo ============================================
echo.
echo Starting server on port 7000...
echo.
timeout /t 1 /nobreak >nul
start http://127.0.0.1:7000
%PYTHON% -m uvicorn app:app --host 127.0.0.1 --port 7000
pause
