@echo off
setlocal
cd /d "%~dp0"
where dotnet >nul 2>nul || (echo .NET SDK 10 is required.& pause & exit /b 1)
dotnet publish "CleanerWindows\CleanerWindows.csproj" --configuration Release -p:Platform=x64 -r win-x64 --self-contained true -o "publish\win-x64"
if errorlevel 1 (
  echo Publish failed.
  pause
  exit /b 1
)
echo.
echo Published to publish\win-x64
echo Run CleanerWindows.exe from that folder.
pause
