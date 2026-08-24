@echo off
echo ===============================================================================
echo Restoring NuGet Packages for Blood Bank Management System
echo ===============================================================================
echo.

cd /d "%~dp0"

echo Checking for NuGet...
where nuget >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo NuGet not found in PATH. Downloading nuget.exe...
    powershell -Command "Invoke-WebRequest -Uri 'https://dist.nuget.org/win-x86-commandline/latest/nuget.exe' -OutFile 'nuget.exe'"
    set NUGET=nuget.exe
) else (
    set NUGET=nuget
)

echo.
echo Restoring packages...
%NUGET% restore bloodbankmanagementsystem.sln

echo.
echo ===============================================================================
echo Package restoration complete!
echo.
echo Next steps:
echo 1. Open Visual Studio
echo 2. Open the solution
echo 3. Build -^> Rebuild Solution
echo 4. Press F5 to run
echo ===============================================================================
echo.
pause
