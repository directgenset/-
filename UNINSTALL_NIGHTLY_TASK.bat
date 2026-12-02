@echo off
chcp 65001 >nul
schtasks /Delete /TN "GENSET AI DESK 4.0 - Nightly Quality Leads" /F
if errorlevel 1 echo 计划任务不存在，或删除失败。
pause
