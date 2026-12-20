@echo off
set "RUTA=%~dp0"
if "%RUTA:~-1%"=="\" set "RUTA=%RUTA:~0,-1%"

powershell -NoProfile -Command ^
  "$root = '%RUTA%';" ^
  "function Show-Tree { param($path, $prefix) $items = Get-ChildItem -LiteralPath $path -Directory | Sort-Object Name; for ($i=0; $i -lt $items.Count; $i++) { $item = $items[$i]; $last = ($i -eq $items.Count - 1); $connector = if ($last) { '└── ' } else { '├── ' }; Write-Output ($prefix + $connector + $item.Name); $newPrefix = $prefix + $(if ($last) { '    ' } else { '│   ' }); Show-Tree -path $item.FullName -prefix $newPrefix } };" ^
  "Write-Output (Split-Path $root -Leaf); Show-Tree -path $root -prefix ''" ^
  > "%~dp0arbol_proyecto.txt"

echo Hecho. Resultado en: %~dp0arbol_proyecto.txt
pause