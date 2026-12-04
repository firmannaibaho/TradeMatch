@echo off
setlocal enabledelayedexpansion

echo ========================================================
echo   TradeMatch - Jalankan di 2 Emulator (Pixel 4 & 9)
echo ========================================================
echo.

set "SDK_DIR=%LOCALAPPDATA%\Android\Sdk"
set "EMULATOR=%SDK_DIR%\emulator\emulator.exe"
set "ADB=%SDK_DIR%\platform-tools\adb.exe"
set "APK_PATH=%~dp0Flutter\build\app\outputs\flutter-apk\app-debug.apk"

if not exist "%APK_PATH%" (
    echo [1/4] APK debug belum ada, menjalankan flutter build apk --debug...
    pushd "%~dp0Flutter"
    call flutter build apk --debug
    if errorlevel 1 (
        echo Build gagal!
        popd
        pause
        exit /b 1
    )
    popd
) else (
    echo [1/4] APK debug terbaru sudah siap: %APK_PATH%
)

echo.
echo [2/4] Membuka Emulator Pixel_4 dan Pixel_9 di layar...
start "Pixel 4 Emulator" "%EMULATOR%" -avd Pixel_4 -dns-server 8.8.8.8,1.1.1.1
timeout /t 5 /nobreak >nul
start "Pixel 9 Emulator" "%EMULATOR%" -avd Pixel_9 -dns-server 8.8.8.8,1.1.1.1

echo.
echo [3/4] Menunggu kedua emulator selesai booting...
:wait_devices
set "DEV_COUNT=0"
for /f "skip=1 tokens=1,2" %%a in ('"%ADB%" devices') do (
    if "%%b"=="device" (
        set /a DEV_COUNT+=1
    )
)
if !DEV_COUNT! LSS 2 (
    echo    Terdeteksi !DEV_COUNT!/2 emulator online... menunggu 5 detik...
    timeout /t 5 /nobreak >nul
    goto wait_devices
)

echo    Kedua emulator terdeteksi! Menunggu boot Android selesai...
for /f "skip=1 tokens=1,2" %%a in ('"%ADB%" devices') do (
    if "%%b"=="device" (
        call :wait_boot %%a
    )
)

echo.
echo [4/4] Menginstall dan membuka TradeMatch di kedua emulator...
for /f "skip=1 tokens=1,2" %%a in ('"%ADB%" devices') do (
    if "%%b"=="device" (
        echo    - Install di %%a ...
        "%ADB%" -s %%a install -r -d "%APK_PATH%"
        echo    - Membuka TradeMatch di %%a ...
        "%ADB%" -s %%a shell monkey -p com.example.project -c android.intent.category.LAUNCHER 1 >nul 2>&1
    )
)

echo.
echo ========================================================
echo   SELESAI! TradeMatch sudah terbuka di Pixel 4 & Pixel 9
echo ========================================================
pause
exit /b 0

:wait_boot
set "SERIAL=%1"
:boot_loop
set "BOOT="
for /f "delims=" %%r in ('"%ADB%" -s %SERIAL% shell getprop sys.boot_completed 2^>nul') do set "BOOT=%%r"
if not "!BOOT!"=="1" (
    timeout /t 3 /nobreak >nul
    goto boot_loop
)
echo    - %SERIAL% siap!
exit /b 0
