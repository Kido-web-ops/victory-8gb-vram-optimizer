@echo off
chcp 65001 >nul
title Victory 8GB VRAM Optimizer - Custom Engine Launcher

echo [1/4] Clearing background VRAM/RAM consumers...
for %%p in (chrome.exe msedge.exe browser.exe firefox.exe Discord.exe Telegram.exe steam.exe EpicGamesLauncher.exe) do (
    taskkill /F /IM %%p >nul 2>&1
)

echo [2/4] Setting up NVMe cache and physical pages redirection...
set "BASE_DIR=%~dp0.."
set "NEW_CACHE=%BASE_DIR%\victory-cache"
set "OLD_CACHE=%LOCALAPPDATA%\victory\cache"

if not exist "%NEW_CACHE%\physical-pages" mkdir "%NEW_CACHE%\physical-pages"
if not exist "%BASE_DIR%\victory-data" mkdir "%BASE_DIR%\victory-data"

if exist "%OLD_CACHE%\*" (
    echo Migrating existing shader cache to local NVMe directory...
    xcopy "%OLD_CACHE%\*" "%NEW_CACHE%\" /E /Y /Q >nul 2>&1
)

echo [3/4] Configuring memory pools and engine variables...
set "VICTORY_CONFIG=%~dp0victory.toml"
set "VICTORY_FILE_BACKED_PAGES=1"
set "PS1=%~dp0scripts\play-rig.ps1"

if not exist "%PS1%" (
    echo ERROR: scripts\play-rig.ps1 not found! Place Turbo.cmd inside your runner directory.
    pause
    exit /b 1
)

if "%~1"=="-warm" (
    echo [WARMUP MODE] Pre-compiling shader pipelines without 3D scene...
    echo Press Ctrl+C anytime to stop safely; progress is saved automatically.
    "%~dp0victory.exe" preload "%~dp0game_scarlett_master.exe"
    pause
    exit /b 0
)

echo [4/4] Boosting CPU process priority and launching runner...
start /B powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 6; Get-Process -Name 'victory','game_scarlett_master' -ErrorAction SilentlyContinue | ForEach-Object { $_.PriorityClass = 'High' }"

powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -NoFullscreen -NoFrameGen -SeriesS -Dlss performance -Preload no -Set "VICTORY_TEXTURE_ROOM_PERCENT=65,VICTORY_PIPELINE_WORKERS=6" %*

echo.
echo Session finished. Check telemetry summary above.
pause
