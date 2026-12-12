@echo off
setlocal
cd /d "%~dp0"
title 香港天气助手 - Windows EXE 构建

echo ==========================================
echo   香港天气助手 - Windows EXE 构建工具
echo ==========================================
echo.

where py >nul 2>nul
if errorlevel 1 (
  echo [错误] 未检测到 Python。请先安装 Python 3.11 或 3.12 x64，
  echo 并在安装时勾选 Add Python to PATH。
  pause
  exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
  echo [1/4] 创建 Python 虚拟环境...
  py -3 -m venv .venv
  if errorlevel 1 goto :failed
)

echo [2/4] 安装或更新依赖...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto :failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto :failed

echo [3/4] 构建 Windows EXE...
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --windowed --onefile --name HongKongWeatherAssistant --collect-all PySide6 main.py
if errorlevel 1 goto :failed

echo [4/4] 检查输出文件...
if not exist "dist\HongKongWeatherAssistant.exe" goto :failed

echo.
echo ==========================================
echo 构建成功！
echo EXE 文件位置：
echo %CD%\dist\HongKongWeatherAssistant.exe
echo ==========================================
echo.
echo 你可以双击 dist 文件夹中的 EXE 运行软件。
pause
exit /b 0

:failed
echo.
echo [构建失败] 请检查上方错误信息。
echo 如提示缺少 Python，请安装 Python 3.11/3.12 x64 后重试。
pause
exit /b 1
