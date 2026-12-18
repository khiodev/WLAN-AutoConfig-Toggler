@echo off
:: --- CHECK FOR ADMIN PERMISSIONS AND REQUEST ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
cd /d "%~dp0"

netsh wlan show settings | findstr /C:"Auto configuration logic is enabled" >nul

if %ERRORLEVEL% EQU 0 (
    color 4
    netsh wlan set autoconfig enabled=no interface="Wi-Fi"
) else (
    color 2
    netsh wlan set autoconfig enabled=yes interface="Wi-Fi"
)

pause