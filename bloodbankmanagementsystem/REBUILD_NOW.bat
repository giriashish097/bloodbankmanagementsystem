@echo off
echo ===============================================================================
echo REBUILD BLOOD BANK MANAGEMENT SYSTEM
echo ===============================================================================
echo.
echo This script will clean and rebuild your project.
echo.
echo Step 1: Killing any running IIS Express instances...
taskkill /F /IM "iisexpress.exe" 2>nul
taskkill /F /IM "w3wp.exe" 2>nul
timeout /t 2 /nobreak >nul
echo Done!
echo.

echo Step 2: Cleaning bin and obj folders...
if exist "bin" rmdir /s /q "bin"
if exist "obj" rmdir /s /q "obj"
echo Done!
echo.

echo Step 3: Recreating folders...
mkdir bin 2>nul
mkdir obj 2>nul
echo Done!
echo.

echo ===============================================================================
echo CLEANUP COMPLETE!
echo ===============================================================================
echo.
echo NOW DO THIS IN VISUAL STUDIO:
echo.
echo 1. Close Visual Studio completely if it's open
echo 2. Open Visual Studio
echo 3. File -^> Open -^> Project/Solution
echo 4. Select: bloodbankmanagementsystem.sln
echo 5. Build -^> Rebuild Solution
echo 6. Press F5 to run
echo.
echo ===============================================================================
pause
