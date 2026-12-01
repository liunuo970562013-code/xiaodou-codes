@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set PYTHONIOENCODING=utf-8
if not exist config.local.bat (
  echo Missing config.local.bat - copy config.local.example.bat and fill it in
  exit /b 1
)
call config.local.bat
if not exist logs mkdir logs
echo ===== %date% %time% ===== >> logs\patrol.log
python scripts\collect_x.py --out posts.json >> logs\patrol.log 2>&1
if errorlevel 1 (
  echo collect failed or blocked, skip this round >> logs\patrol.log
  exit /b 0
)
python scripts\patrol.py --posts posts.json >> logs\patrol.log 2>&1
endlocal
