@echo off
REM Helper script untuk menjalankan Laravel Project di Laragon
REM Usage: php-cmd.bat "command"

setlocal enabledelayedexpansion

set "PHP_PATH=c:\laragon\bin\php\php-8.4.1-Win32-vs17-x64\php.exe"
set "PROJECT_PATH=c:\laragon\www\Tugas 14"

cd /d "%PROJECT_PATH%"

if "%1"=="" (
    echo Usage: php-cmd.bat "artisan command"
    echo Example: php-cmd.bat "migrate"
    echo Example: php-cmd.bat "serve"
    exit /b 1
)

"%PHP_PATH%" artisan %*
