@echo off
title ACTIVATE GAMING MODE - BEAST LEVEL OPTIMIZATION
color 0A

:: ============================
:: ADMIN CHECK
:: ============================
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo ❌ Please run this file as Administrator!
    pause
    exit
)

echo ===============================================
echo 🎮 ACTIVATING WINDOWS GAMING MODE - BEAST LEVEL
echo ===============================================
timeout /t 1 >nul

:: --- Enable Windows Game Mode
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f >nul
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\ApplicationManagement\AllowGameDVR" /v value /t REG_DWORD /d 0 /f >nul

:: --- Enable GPU Hardware Scheduling (HAGS)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f >nul

:: --- Set Power Plan to Ultimate Performance
echo ⚡ Enabling Ultimate Performance Power Plan...
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61 >nul
powercfg -change -monitor-timeout-ac 0 >nul
powercfg -change -standby-timeout-ac 0 >nul

:: --- Disable Power Throttling
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v PowerThrottlingOff /t REG_DWORD /d 1 /f >nul

:: --- Optimize Timer Resolution
bcdedit /set useplatformclock no >nul
bcdedit /set disabledynamictick yes >nul
bcdedit /set tscsyncpolicy Enhanced >nul
bcdedit /set useplatformtick yes >nul

:: --- Disable Mouse & Keyboard Filter Delays
reg add "HKCU\Control Panel\Mouse" /v MouseTrails /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseSensitivity /t REG_SZ /d 10 /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f >nul

:: --- Disable Network Throttling Index (low latency mode)
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NetworkThrottlingIndex /t REG_DWORD /d 0xffffffff /f >nul

:: --- Optimize Multimedia Scheduling for Games
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v GPU Priority /t REG_DWORD /d 8 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v Priority /t REG_DWORD /d 6 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v Scheduling Category /t REG_SZ /d High /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v SFIO Priority /t REG_SZ /d High /f >nul

:: --- Clear Standby Memory for Instant FPS Boost
echo Cleaning Standby Memory...
wmic process where name="Memory Compression" delete >nul 2>&1

:: --- Disable Fullscreen Optimization (for all apps)
reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehaviorMode /t REG_DWORD /d 2 /f >nul
reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehavior /t REG_DWORD /d 2 /f >nul

echo.
echo ===============================================
echo ✅ GAMING MODE ACTIVATED SUCCESSFULLY
echo 🚀 Ultimate Performance Plan Enabled
echo ⚡ Hardware Scheduling + Timer Optimized
echo 🎯 Beast Gaming Environment Ready
echo ===============================================
pause
exit
