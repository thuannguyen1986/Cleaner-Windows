@echo off
setlocal
cd /d "%~dp0"
where dotnet >nul 2>nul || (echo .NET SDK 10 is required.& pause & exit /b 1)
dotnet restore "CleanerWindows.slnx" -p:Platform=x64 || goto failed
dotnet build "CleanerWindows\CleanerWindows.csproj" --configuration Release -p:Platform=x64 || goto failed
echo.
echo Build completed. Output is under CleanerWindows\bin\Release\
pause
exit /b 0
:failed
echo Build failed.
pause
exit /b 1
