@echo off
rem CAMBIA esta IP por la IP local real de tu TV box
set IP=192.168.1.148
set PORT=5555

echo Conectando a %IP%:%PORT% ...
.\adb.exe connect %IP%:%PORT%

.\adb.exe devices | findstr "%IP%:%PORT%.*device" >nul
if %errorlevel%==0 (
    echo Conectado exitosamente
) else (
    echo Error de conexion
)
pause
