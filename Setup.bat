@echo off
title My Folder Locker - One Click Setup
cd /d "%~dp0"
echo ==========================================
echo   My Folder Locker - One Click Setup
echo ==========================================
echo.

where python >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Python not found.
  echo Install Python 3.12 from https://www.python.org/downloads/
  echo IMPORTANT: tick "Add python.exe to PATH" during install.
  start https://www.python.org/downloads/
  pause
  exit /b 1
)

echo [1/3] Installing required libraries...
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo [ERROR] Library installation failed. Check internet connection.
  pause
  exit /b 1
)

echo.
echo [2/3] Building My Folder Locker program (may take 1-3 minutes)...
cd src
python -m PyInstaller --noconsole --onefile --clean --name MyFolderLocker main.py
if errorlevel 1 (
  echo [ERROR] Build failed.
  cd ..
  pause
  exit /b 1
)
cd ..

echo.
echo [3/3] Creating Desktop icon...
copy /y "src\dist\MyFolderLocker.exe" "%USERPROFILE%\Desktop\My Folder Locker.exe" >nul
if errorlevel 1 (
  echo [WARNING] Could not copy to Desktop. Use: src\dist\MyFolderLocker.exe
) else (
  echo Done! Double-click "My Folder Locker" on your Desktop.
)
echo.
pause
