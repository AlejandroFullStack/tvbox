#!/bin/bash
# CAMBIA esta IP por la IP local real de tu TV box
IP="192.168.1.148"
PORT="5555"

echo "Conectando a $IP:$PORT ..."
adb connect "$IP:$PORT"

if adb devices | grep -q "$IP:$PORT.*device"; then
    echo "Conectado exitosamente"
else
    echo "Error de conexion"
    exit 1
fi

echo ""
echo "Bloqueando TMS ..."
adb shell pm suspend com.sdmc.tms
adb shell pm clear com.sdmc.tms
adb shell appops set com.sdmc.tms RUN_IN_BACKGROUND deny
adb shell appops set com.sdmc.tms RUN_ANY_IN_BACKGROUND deny
adb shell appops set com.sdmc.tms WAKE_LOCK deny
adb shell appops set com.sdmc.tms START_FOREGROUND deny

echo ""
echo "TMS bloqueado, launcher libre!"
