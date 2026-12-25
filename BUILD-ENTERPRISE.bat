@echo off
setlocal EnableExtensions
cd /d "%~dp0"

where dotnet >nul 2>nul || (
    echo ERROR: .NET 10 SDK is required.
    exit /b 1
)

dotnet --list-sdks | findstr /b "10." >nul || (
    echo ERROR: Install the .NET 10 SDK.
    exit /b 1
)

set "OUT=%CD%\artifacts\publish\win-x64"

if not exist "%CD%\artifacts" mkdir "%CD%\artifacts"
if not exist "%CD%\artifacts\publish" mkdir "%CD%\artifacts\publish"

echo.
echo ==========================================
echo Cleaner Windows 2.0.3 - Enterprise Build
echo Target: Windows x64 - NativeAOT
echo ==========================================
echo.

echo [1/5] Restore NativeAOT x64 dependencies...
dotnet restore "CleanerWindows\CleanerWindows.csproj" ^
    -p:Platform=x64 ^
    -p:PublishAot=true ^
    -r win-x64

if errorlevel 1 goto failed

echo.
echo [2/5] Build Release x64...
dotnet build "CleanerWindows\CleanerWindows.csproj" ^
    --configuration Release ^
    --no-restore ^
    -p:Platform=x64 ^
    -p:PublishAot=true ^
    -r win-x64

if errorlevel 1 goto failed

echo.
echo [3/5] Clean previous publish output...
if exist "%OUT%" rmdir /s /q "%OUT%"

if exist "%OUT%" (
    echo ERROR: Cannot remove previous publish directory.
    goto failed
)

mkdir "%OUT%"
if errorlevel 1 goto failed

echo.
echo [4/5] Publish self-contained NativeAOT x64...
dotnet publish "CleanerWindows\CleanerWindows.csproj" ^
    --configuration Release ^
    --no-restore ^
    -p:Platform=x64 ^
    -p:PublishAot=true ^
    -r win-x64 ^
    --self-contained true ^
    -o "%OUT%"

if errorlevel 1 goto failed

echo.
echo [5/5] Verify release files...

if not exist "%OUT%\CleanerWindows.exe" (
    echo ERROR: NativeAOT executable is missing.
    goto failed
)

if not exist "%OUT%\CleanerWindows.pri" (
    if not exist "%OUT%\resources.pri" (
        echo ERROR: PRI resource file is missing.
        goto failed
    )
)

echo.
echo Executable:
dir "%OUT%\CleanerWindows.exe"

echo.
echo Generating SHA-256 checksum...
certutil -hashfile "%OUT%\CleanerWindows.exe" SHA256 > "%OUT%\CleanerWindows.exe.sha256.txt"

if errorlevel 1 goto failed

echo.
echo ==========================================
echo NATIVEAOT PUBLISH COMPLETED SUCCESSFULLY
echo ==========================================
echo Output: %OUT%
echo Checksum: %OUT%\CleanerWindows.exe.sha256.txt
echo.
echo IMPORTANT:
echo Test on clean Windows 10/11 x64 before deployment.
echo Code signing, SBOM, security review and pilot testing
echo are still required for enterprise distribution.
echo ==========================================

exit /b 0

:failed
echo.
echo ==========================================
echo BUILD/PUBLISH FAILED
echo Review the first reported error above.
echo ==========================================
exit /b 1