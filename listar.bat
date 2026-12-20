@echo off
setlocal enabledelayedexpansion

REM ==== Carpeta donde está este .bat ====
set "RUTA=%~dp0"
REM Quita la barra final (opcional, para que quede limpio)
if "%RUTA:~-1%"=="\" set "RUTA=%RUTA:~0,-1%"

set "SALIDA=%~dp0listado_completo.txt"

echo Listando en: %RUTA%
echo Generando listado...

> "%SALIDA%" (
    echo === CARPETAS ===
    for /r "%RUTA%" /d %%D in (*) do (
        echo %%~fD
    )
    echo.
    echo === ARCHIVOS ===
    for /r "%RUTA%" %%F in (*) do (
        echo %%~fF
    )
)

echo.
echo Hecho. Resultado en: %SALIDA%
pause