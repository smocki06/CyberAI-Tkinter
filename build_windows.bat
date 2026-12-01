@echo off
setlocal
cd /d "%~dp0"

 echo [1/4] Checking Python...
py -3 --version >nul 2>&1
if errorlevel 1 (
  echo Python 3.10+ is required for building. Install it from python.org and retry.
  pause
  exit /b 1
)

echo [2/4] Installing build dependencies...
py -3 -m pip install --upgrade pip
if errorlevel 1 goto failed
py -3 -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto failed

echo [3/4] Building standalone CyberAI.exe...
py -3 -m PyInstaller --noconfirm --clean --windowed --onefile --name CyberAI --add-data "model;model" --collect-all phonenumbers main.py
if errorlevel 1 goto failed

if not exist "dist\CyberAI.exe" goto failed

echo [4/4] Creating Windows installer (if Inno Setup is installed)...
if exist "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" installer\CyberAI.iss
  if errorlevel 1 goto failed
) else if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles%\Inno Setup 6\ISCC.exe" installer\CyberAI.iss
  if errorlevel 1 goto failed
) else (
  echo Inno Setup 6 not found. The portable EXE is ready in dist\CyberAI.exe.
  echo Install Inno Setup 6, then run this script again to produce the installer.
)

echo.
echo Build finished.
echo Portable app: dist\CyberAI.exe
echo Installer, when built: dist\CyberAI-Setup.exe
pause
exit /b 0

:failed
echo.
echo BUILD FAILED. Review the error above.
pause
exit /b 1
