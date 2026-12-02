@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
  echo Python launcher not found. Install Python 3.11 or 3.12 first.
  pause
  exit /b 1
)
py -3 app.py
if errorlevel 1 pause
