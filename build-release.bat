@echo off
title UB Calculator Release Builder

echo ====================================
echo    UB Calculator Release Builder
echo ====================================
echo.

echo Cleaning previous builds...
if exist dist rmdir /s /q dist 2>nul
mkdir dist 2>nul

echo.
echo Building portable version...
call npm run build:portable
if %errorlevel% neq 0 (
    echo Error building portable version!
    pause
    exit /b 1
)

echo.
echo Renaming portable executable...
if exist "dist\UB Calculator 1.0.0.exe" (
    ren "dist\UB Calculator 1.0.0.exe" "UB-Calculator-1.0.0-Portable.exe"
    echo Portable version created: UB-Calculator-1.0.0-Portable.exe
)

echo.
echo Building installer version...
call npm run build:installer
if %errorlevel% neq 0 (
    echo Warning: Installer build may have failed, continuing...
)

echo.
echo Creating ZIP package...
powershell -Command "Compress-Archive -Path 'dist\UB-Calculator-1.0.0-Portable.exe' -DestinationPath 'dist\UB-Calculator-1.0.0-Portable.zip' -Force"

echo.
echo ====================================
echo     Build Complete!
echo ====================================
echo Available files in dist/:
dir dist\*.exe dist\*.zip 2>nul

echo.
echo Ready for GitHub release!
echo - Portable EXE: UB-Calculator-1.0.0-Portable.exe
echo - ZIP Package: UB-Calculator-1.0.0-Portable.zip
echo - Installer: UB Calculator Setup 1.0.0.exe (if created)
echo.
pause
