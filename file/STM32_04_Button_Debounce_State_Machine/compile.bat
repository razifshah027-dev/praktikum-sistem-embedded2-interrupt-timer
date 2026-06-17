@echo off
REM Simple compilation script for STM32F103C8

echo Program 04: Button Debounce State Machine - STM32
echo================================================
echo.

REM Set PlatformIO path
set VENV_PATH=.\.venv\Scripts\python.exe
set PIO_CMD=%VENV_PATH% -m platformio

echo Attempting solution 1: Clean rebuild with reduced parallel jobs...
del /S /Q .\.pio > nul 2>&1
%PIO_CMD% run --target upload

if errorlevel 1 (
    echo.
    echo === ALTERNATIVE SOLUTIONS ===
    echo.
    echo If upload failed, please try one of these options:
    echo.
    echo 1. Use VS Code PlatformIO Extension:
    echo    - Click PlatformIO icon on left panel
    echo    - Click Upload button
    echo.
    echo 2. Use Arduino IDE (if installed):
    echo    - File ^> Open ^> src\main.cpp
    echo    - Verify board is STM32F1 Series, BluePill F103C8
    echo    - Upload
    echo.
    echo 3. Use ST-Link Utility or STM32CubeProgrammer:
    echo    - Locate compiled .bin file in .pio\build\bluepill_f103c8\
    echo    - Use GUI tool to flash the device
    echo.
) else (
    echo.
    echo SUCCESS! Program uploaded to STM32.
    echo.
)

pause
