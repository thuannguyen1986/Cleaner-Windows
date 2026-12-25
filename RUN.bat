@echo off
setlocal
cd /d "%~dp0"
echo ==========================================
echo          Cleaner Windows - RUN
echo ==========================================
where dotnet >nul 2>nul
if errorlevel 1 (
  echo [ERROR] .NET SDK 10 is not installed or not in PATH.
  echo Install .NET 10 SDK, then run this file again.
  pause
  exit /b 1
)
dotnet --list-sdks | findstr /b "10." >nul
if errorlevel 1 (
  echo [ERROR] .NET 10 SDK is required.
  echo Install .NET 10 SDK from https://dotnet.microsoft.com/download/dotnet/10.0
  pause
  exit /b 1
)
echo Restoring packages...
dotnet restore "CleanerWindows.slnx" -p:Platform=x64
if errorlevel 1 goto failed
echo Starting Cleaner Windows...
dotnet run --project "CleanerWindows\CleanerWindows.csproj" --configuration Debug -p:Platform=x64
if errorlevel 1 goto failed
exit /b 0
:failed
echo.
echo [ERROR] Build or launch failed. Review the messages above.
pause
exit /b 1
