@echo off
chcp 65001 >nul
set PYTHON=C:\Users\14940\AppData\Local\Python\bin\python.exe

cd /d D:\NucleiAI

echo ============================================
echo   NucleiAI - AI Vulnerability Management
echo ============================================
echo.
echo [1/2] Starting vuln test target on port 9999...
start "NucleiAI-Target" /min cmd /c "cd /d D:\NucleiAI\test-target && %PYTHON% vuln_server.py 9999"

echo [2/2] Starting web dashboard on port 8080...
timeout /t 2 /nobreak >nul
start http://127.0.0.1:8080
%PYTHON% run.py
pause
