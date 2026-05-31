# CAMBIA esta IP por la IP local real de tu TV box
$IP = "192.168.1.148"
$PORT = 5555

$ADB = ".\adb.exe"

Write-Host "Conectando a $IP`:$PORT ..." -ForegroundColor Cyan
& $ADB connect "$IP`:$PORT"

$result = & $ADB devices
if ($result -match "$IP`:$PORT\s+device") {
    Write-Host "Conectado exitosamente" -ForegroundColor Green
} else {
    Write-Host "Error de conexion" -ForegroundColor Red
    exit 1
}

Write-Host "`nBloqueando TMS ..." -ForegroundColor Yellow
& $ADB shell pm suspend com.sdmc.tms
& $ADB shell pm clear com.sdmc.tms
& $ADB shell appops set com.sdmc.tms RUN_IN_BACKGROUND deny
& $ADB shell appops set com.sdmc.tms RUN_ANY_IN_BACKGROUND deny
& $ADB shell appops set com.sdmc.tms WAKE_LOCK deny
& $ADB shell appops set com.sdmc.tms START_FOREGROUND deny

Write-Host "`nTMS bloqueado, launcher libre!" -ForegroundColor Green
