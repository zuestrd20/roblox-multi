@echo off
title Roblox Multi-Instance Auto Unlocker
cd /d "%~dp0"

:: 自動請求系統管理員權限
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ========================================================
echo   Roblox 多開自動解除腳本運作中（掛機專用）
echo   請保持此視窗開啟，直接在瀏覽器啟動多個帳號即可
echo ========================================================
echo.

:loop
for /f "tokens=3,6 delims=: " %%a in ('handle64.exe -a -nobanner -accepteula "ROBLOX_singletonEvent" 2^>nul ^| findstr /i "Event"') do (
    echo [偵測到限制] 正在解除 PID: %%a 的單開鎖定...
    handle64.exe -c %%b -p %%a -y -nobanner >nul 2>&1
)
timeout /t 3 /nobreak >nul
goto loop
