@echo off
cd /d "%~dp0"
set PY=
where py >nul 2>nul && set PY=py -3
if not defined PY (
  where python >nul 2>nul && set PY=python
)
if not defined PY (
  echo Python not found. Install Python 3.10+ from https://www.python.org/downloads/ and tick "Add Python to PATH".
  pause
  exit /b 1
)
%PY% -c "import phonenumbers" >nul 2>nul
if errorlevel 1 (
  echo Installing dependencies from requirements.txt ...
  %PY% -m pip install -r requirements.txt
  if errorlevel 1 (
    echo Could not install dependencies. Check your internet connection and run: %PY% -m pip install -r requirements.txt
    pause
    exit /b 1
  )
)
where pyw >nul 2>nul
if %errorlevel%==0 (
  start "" pyw main.py
  exit /b
)
%PY% main.py
