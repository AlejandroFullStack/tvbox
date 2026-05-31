# TV Box - Desbloquear Launcher

Scripts para conectar vía ADB a un TV box SDMC (Entel DIW585 / Deco) y desbloquear el launcher eliminando las restricciones de **TMS (SDMC)**.

## Problema

El TV box tiene un launcher bloqueado por la app **`com.sdmc.tms`** (Telecom Management System), que:

- Actúa como **Device Admin** para forzar lockTask
- Revierte cualquier cambio de launcher al original
- Se reinicia automáticamente al bootear el dispositivo

## Solución

Los scripts aplican los siguientes bloqueos vía ADB:

| Comando | Efecto |
|---|---|
| `pm suspend com.sdmc.tms` | Suspende la app (persiste tras reinicio) |
| `pm clear com.sdmc.tms` | Limpia datos almacenados |
| `dpm remove-active-admin` | Remueve permisos de administrador |
| `appops set ... deny` | Bloquea background, wakelocks y foreground |

## Requisitos

- TV box en la misma red local
- ADB habilitado en el TV box (Ajustes > Opciones desarrollador > Depuración USB)
- IP local del TV box — averíguala con `ip a` en el TV box o desde el router
  (ejemplo: `192.168.1.148:5555`, **debes reemplazarla por tu IP real**)

## Uso

### Windows (PowerShell)

```powershell
.\conectar_tvbox.ps1
```

### Windows (Batch, doble clic)

```
conectar_tvbox.bat
```

### Linux / Mac / Termux

```bash
chmod +x conectar_tvbox.sh
./conectar_tvbox.sh
```

### Manual (cualquier SO con ADB)

```bash
# Reemplaza 192.168.1.148 por la IP real de tu TV box
adb connect 192.168.1.148:5555
adb shell pm suspend com.sdmc.tms
adb shell pm clear com.sdmc.tms
adb shell appops set com.sdmc.tms RUN_IN_BACKGROUND deny
adb shell appops set com.sdmc.tms RUN_ANY_IN_BACKGROUND deny
adb shell appops set com.sdmc.tms WAKE_LOCK deny
adb shell appops set com.sdmc.tms START_FOREGROUND deny
```

## Apps bloqueadoras identificadas

| Paquete | Rol |
|---|---|
| `com.sdmc.tms` | Forza launcher y revierte cambios |
| `com.sdmc.tms.daemon` | Proceso daemon del TMS |
| `com.sdmc.leakbackcustomer` | Revierte el launcher al original |
| `com.sdmc.GlobalKey` | Captura botón Home |

## Notas

- La IP `192.168.1.148` en los scripts es un **ejemplo**. Cámbiala por la IP local real de tu TV box
- Los bloqueos vía `pm suspend` y `appops` persisten tras reinicio
- Si se necesita restaurar: `adb shell pm unsuspend com.sdmc.tms`
