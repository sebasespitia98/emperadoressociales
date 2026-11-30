@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Social Empires - servidor local

where python >nul 2>nul
if errorlevel 1 (
  echo.
  echo  No se encontro Python.
  echo  Instalalo desde https://www.python.org/downloads/
  echo  y en el instalador marca la casilla "Add Python to PATH".
  echo.
  pause
  exit /b
)

echo Instalando o revisando lo necesario (solo tarda la primera vez)...
python -m pip install --quiet --disable-pip-version-check flask jsonpatch

echo Abriendo el juego en el navegador...
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep 5; try { Start-Process msedge -ArgumentList '--user-data-dir=%LOCALAPPDATA%\SocialEmpiresLocal','--autoplay-policy=no-user-gesture-required','--no-first-run','http://127.0.0.1:5050/' -ErrorAction Stop } catch { Start-Process 'http://127.0.0.1:5050/' }"

echo.
echo  El juego corre en http://127.0.0.1:5050
echo  NO cierres esta ventana mientras juegas. Para apagarlo, cierrala.
echo.
python server.py
pause
