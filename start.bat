@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title AutoXXT

echo ============================================
echo   AutoXXT 一键启动
echo ============================================
echo.

rem ---- 找 autoxxt 环境的 python.exe ----
set "PY="
if /i "%CONDA_DEFAULT_ENV%"=="autoxxt" if exist "%CONDA_PREFIX%\python.exe" set "PY=%CONDA_PREFIX%\python.exe"
if not defined PY if exist "E:\anaconda3\envs\autoxxt\python.exe" set "PY=E:\anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "E:\Anaconda3\envs\autoxxt\python.exe" set "PY=E:\Anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "D:\anaconda3\envs\autoxxt\python.exe" set "PY=D:\anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "D:\Anaconda3\envs\autoxxt\python.exe" set "PY=D:\Anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "C:\anaconda3\envs\autoxxt\python.exe" set "PY=C:\anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "C:\ProgramData\Anaconda3\envs\autoxxt\python.exe" set "PY=C:\ProgramData\Anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "C:\ProgramData\Miniconda3\envs\autoxxt\python.exe" set "PY=C:\ProgramData\Miniconda3\envs\autoxxt\python.exe"
if not defined PY if exist "%USERPROFILE%\anaconda3\envs\autoxxt\python.exe" set "PY=%USERPROFILE%\anaconda3\envs\autoxxt\python.exe"
if not defined PY if exist "%USERPROFILE%\miniconda3\envs\autoxxt\python.exe" set "PY=%USERPROFILE%\miniconda3\envs\autoxxt\python.exe"
if not defined PY for /f "delims=" %%F in ('where python 2^>nul') do if not defined PY set "PY=%%F"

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
