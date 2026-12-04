@echo off
chcp 65001 >nul
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel% equ 0 (
    py -3 mechova_hra.py
    goto :check
)

where python >nul 2>nul
if %errorlevel% equ 0 (
    python mechova_hra.py
    goto :check
)

if exist "dist\MechovaHra.exe" (
    dist\MechovaHra.exe
    goto :check
)

echo Python 3 ani spustitelny soubor hry nebyl nalezen.
goto :end

:check
if not %errorlevel% equ 0 (
    echo.
    echo Hru se nepodarilo spustit. Zkontroluj, ze je nainstalovany Python 3.
)

:end
pause
