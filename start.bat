@echo off
chcp 65001 >nul
setlocal

where python >nul 2>&1
if errorlevel 1 (
    echo [错误] 未在本机 PATH 中找到 python.exe。
    echo 请先安装 Python 并确保已加入 PATH。
    pause
    exit /b 1
)

set "PYEXE="
for /f "delims=" %%P in ('where python') do (
    if not defined PYEXE set "PYEXE=%%P"
)
if not defined PYEXE (
    echo [错误] 无法确定 python.exe 路径。
    pause
    exit /b 1
)

"%PYEXE%" -c "" >nul 2>&1
if errorlevel 1 (
    echo [错误] PATH 中的 python.exe 不可用：%PYEXE%
    pause
    exit /b 1
)

taskkill /F /IM nginx.exe >nul 2>&1
for /f "tokens=5" %%a in ('netstat -ano -p tcp ^| findstr /r /c:":5050 .*LISTENING"') do (
    taskkill /F /PID %%a >nul 2>&1
)
for /f "tokens=5" %%a in ('netstat -ano -p tcp ^| findstr /r /c:":10000 .*LISTENING"') do (
    taskkill /F /PID %%a >nul 2>&1
)

start "益起跑-Flask后端" /d "%~dp0server" "%PYEXE%" main.py
start "益起跑-Nginx" /b /d "%~dp0server\nginx" "%~dp0server\nginx\nginx.exe"

cd /d %~dp0
start "" "http://127.0.0.1:10000"
start "" "%PYEXE%" "%~dp0data_client\db_client.py"