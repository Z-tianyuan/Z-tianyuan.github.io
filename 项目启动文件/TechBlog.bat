@echo off
chcp 65001 >nul
set HUGO=D:\hugo\bin\hugo.exe

cd /d D:\my-tech-blog

echo ============================================
echo   Tech Blog - Hugo Dev Server
echo ============================================
echo.
echo Starting Hugo server on port 1313...
echo.
timeout /t 1 /nobreak >nul
start http://127.0.0.1:1313
%HUGO% server --port 1313 --bind 127.0.0.1
pause
