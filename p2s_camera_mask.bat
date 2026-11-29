@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo MP4ファイルをこのバッチファイルにドラッグ＆ドロップしてください。
    pause
    exit /b 1
)

set "INPUT=%~1"
set "MASK=%~dp0mask.png"
set "OUTPUT=%~dpn1_masked%~x1"

if not exist "%MASK%" (
    echo マスクファイルが見つかりません: %MASK%
    pause
    exit /b 1
)

if not exist "%INPUT%" (
    echo 入力ファイルが見つかりません: %INPUT%
    pause
    exit /b 1
)

echo 入力: %INPUT%
echo マスク: %MASK%
echo 出力: %OUTPUT%
echo.

ffmpeg -y -i "%INPUT%" -i "%MASK%" -filter_complex "[0:v][1:v]overlay=0:0" -c:a copy "%OUTPUT%"

if %errorlevel% equ 0 (
    echo.
    echo 完了しました: %OUTPUT%
) else (
    echo.
    echo エラーが発生しました。
)

pause