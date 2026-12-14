@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title AutoXXT

echo ============================================
echo   AutoXXT 一键启动
echo ============================================
echo.

rem ---- 1) 找 autoxxt 环境的 python.exe ----
rem 当前已激活 conda 环境时优先用它的 python
set "PY="
if defined CONDA_PREFIX if exist "%CONDA_PREFIX%\python.exe" set "PY=%CONDA_PREFIX%\python.exe"

rem 否则在常见 conda 安装位置里找 autoxxt 环境（不依赖 conda 初始化）
if not defined PY (
  for %%R in (
    "E:\anaconda3"
    "E:\Anaconda3"
    "D:\anaconda3"
    "D:\Anaconda3"
    "C:\anaconda3"
    "C:\ProgramData\Anaconda3"
    "C:\ProgramData\Miniconda3"
    "%USERPROFILE%\anaconda3"
    "%USERPROFILE%\miniconda3"
  ) do (
    if not defined PY if exist "%%~R\envs\autoxxt\python.exe" set "PY=%%~R\envs\autoxxt\python.exe"
  )
)

rem 最后退回 PATH 里的 python（万一你直接 pip install 在别处）
if not defined PY (
  for %%P in (python.exe python3.exe) do (
    if not defined PY for /f "delims=" %%F in ('where %%P 2^>nul') do (
      if not defined PY set "PY=%%F"
    )
  )
)

if not defined PY (
  echo [错误] 没找到 Python，请先建环境：
  echo     conda create -n autoxxt python=3.11 -y
  echo     conda activate autoxxt
  echo     pip install -r requirements.txt
  echo.
  echo 然后重新双击本脚本即可。
  pause
  exit /b 1
)

echo 使用 Python：%PY%
echo 正在启动 AutoXXT（首次会拉起带调试端口的 Edge，登录一次即可）...
echo.

"%PY%" -u run.py
set "CODE=%ERRORLEVEL%"

if not "%CODE%"=="0" (
  echo.
  echo [退出] run.py 返回错误码 %CODE%。
  echo 详细原因看：runs\startup_error.txt
  echo.
  pause
  exit /b %CODE%
)

endlocal
