@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "OTAKUVERSE" http://localhost:8765
  py -m http.server 8765
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    start "OTAKUVERSE" http://localhost:8765
    python -m http.server 8765
  ) else (
    echo No se encontro Python.
    echo Instala Python 3 y vuelve a ejecutar este archivo.
    pause
  )
)
endlocal
