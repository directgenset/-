@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title GENSET AI DESK 4.0 - Windows Builder
echo ==========================================
echo       GENSET AI DESK 4.0 Windows Builder
echo ==========================================
echo.
where py >nul 2>nul
if errorlevel 1 (
  echo Python 3.11 or 3.12 was not found.
  echo Install Python and enable Add python.exe to PATH.
  start https://www.python.org/downloads/windows/
  pause
  exit /b 1
)
echo [1/4] Installing dependencies...
py -3 -m pip install --upgrade pip
if errorlevel 1 goto failed
py -3 -m pip install -r requirements.txt
if errorlevel 1 goto failed
echo.
echo [2/4] Building Windows application...
py -3 -m PyInstaller --noconfirm --clean --onedir --windowed --name GENSET_AI_DESK app.py
if errorlevel 1 goto failed
echo.
echo [3/4] Copying support files...
copy /Y "INSTALL_NIGHTLY_TASK.bat" "dist\GENSET_AI_DESK\" >nul
if errorlevel 1 goto failed
copy /Y "UNINSTALL_NIGHTLY_TASK.bat" "dist\GENSET_AI_DESK\" >nul
if errorlevel 1 goto failed
copy /Y "NIGHTLY_SEARCH_SETUP.md" "dist\GENSET_AI_DESK\" >nul
if errorlevel 1 goto failed
echo.
echo [4/4] Build completed.
echo EXE: %CD%\dist\GENSET_AI_DESK\GENSET_AI_DESK.exe
echo Note: Windows runtime testing is still required before production use.
pause
exit /b 0
:failed
echo.
echo Build failed. Please save the full error output.
pause
exit /b 1
