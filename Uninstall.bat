@echo off
title My Folder Locker - Uninstall
echo IMPORTANT: Unlock ALL locked folders in the app BEFORE uninstalling.
echo.
pause
del /q "%USERPROFILE%\Desktop\My Folder Locker.exe" 2>nul
rmdir /s /q "%~dp0src\build" 2>nul
rmdir /s /q "%~dp0src\dist" 2>nul
del /q "%~dp0src\MyFolderLocker.spec" 2>nul
echo.
echo Desktop icon and build files removed.
echo Settings (folder list and password hash) are in: %APPDATA%\MyFolderLocker
echo Delete that folder too if you want a full removal.
echo.
pause
