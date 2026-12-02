@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title GENSET AI DESK - 安装夜间搜客计划任务
set "CFG=%LOCALAPPDATA%\GensetAIDesk4_Test\ai_config.json"
if not exist "%CFG%" (
  echo 未找到 4.0 配置文件。请先启动程序，在 AI 模型中心保存夜间搜客设置。
  pause
  exit /b 1
)
for /f "usebackq delims=" %%T in (`powershell -NoProfile -Command "$c=Get-Content -Raw -Encoding UTF8 '%CFG%' ^| ConvertFrom-Json; if(-not $c.nightly_search_enabled){exit 3}; if($c.nightly_search_time -notmatch '^(?:[01]\d|2[0-3]):[0-5]\d$'){exit 4}; $c.nightly_search_time"`) do set "RUNAT=%%T"
if not defined RUNAT (
  echo 夜间搜客未启用，或时间格式无效。请在 AI 模型中心启用并保存。
  pause
  exit /b 1
)
set "EXE=%~dp0GENSET_AI_DESK.exe"
if not exist "%EXE%" set "EXE=%~dp0dist\GENSET_AI_DESK\GENSET_AI_DESK.exe"
if exist "%EXE%" (
  set TASKCMD="%EXE%" --scheduled-quality-search
) else (
  for /f "delims=" %%P in ('where pythonw.exe 2^>nul') do if not defined PYTHONW set "PYTHONW=%%P"
  if not defined PYTHONW (
    echo 未找到 pythonw.exe。请先运行 build_windows.bat 完成打包，或安装 Python 并加入 PATH。
    pause
    exit /b 1
  )
  set TASKCMD="%PYTHONW%" "%~dp0app.py" --scheduled-quality-search
)
schtasks /Create /TN "GENSET AI DESK 4.0 - Nightly Quality Leads" /SC DAILY /ST %RUNAT% /TR %TASKCMD% /F /RL LIMITED
if errorlevel 1 (
  echo 计划任务创建失败。请检查 Windows 任务计划权限。
  pause
  exit /b 1
)
echo.
echo 已创建每日 %RUNAT% 夜间搜客任务。
echo 注意：电脑需开机；使用 python 模式时需保留 Python 环境；联网和 API Key 必须可用。
echo 运行日志：%%LOCALAPPDATA%%\GensetAIDesk4_Test\nightly_quality_search.log
pause
