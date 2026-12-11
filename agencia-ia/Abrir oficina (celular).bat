@echo off
chcp 65001 >nul
title Mi Agencia IA - modo celular
rem ---------------------------------------------------------------
rem  Mi Agencia IA - abre la oficina virtual con doble clic.
rem  Este archivo debe quedarse dentro de la carpeta agencia-ia.
rem ---------------------------------------------------------------
cd /d "%~dp0"

if not exist "package.json" (
  echo.
  echo  [ERROR] Este archivo no esta dentro de la carpeta agencia-ia.
  echo  Muevelo a la carpeta que contiene package.json, server y web.
  echo.
  pause
  exit /b 1
)

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo  [ERROR] No se encontro Node.js. Instalalo desde https://nodejs.org
  echo  ^(version LTS, instalador "Windows 64-bit Installer"^) y vuelve a intentar.
  echo.
  pause
  exit /b 1
)

rem Si la oficina ya esta abierta, solo se abre el navegador.
netstat -ano | findstr /r /c:":8787 .*LISTENING" >nul
if not errorlevel 1 (
  echo  La oficina ya esta funcionando. Abriendo el navegador...
  start "" http://localhost:5173
  timeout /t 3 >nul
  exit /b 0
)

rem Primera vez (o despues de actualizar): instala lo necesario.
if not exist "node_modules" (
  echo.
  echo  Primera vez: instalando lo necesario. Puede tardar unos minutos...
  echo.
  call npm install
  if errorlevel 1 (
    echo.
    echo  [ERROR] Fallo "npm install". Toma una captura de esta ventana.
    pause
    exit /b 1
  )
  call npm install-scripts approve ffmpeg-static >nul 2>nul
  call npm rebuild ffmpeg-static
)

echo.
echo  ==============================================================
echo   MI AGENCIA IA - la oficina se abrira en el navegador.
echo   NO cierres esta ventana mientras uses la oficina.
echo   Para apagarla: pulsa Ctrl + C y luego S.
echo  ==============================================================
echo.
echo  Modo celular: en tu celular (mismo Wi-Fi) abre la direccion y el PIN
echo  que apareceran abajo junto a "MODO CELULAR ACTIVO".
echo.
rem Abre el navegador cuando el servidor ya este listo.
start "" /min cmd /c "timeout /t 8 /nobreak >nul & start http://localhost:5173"

call npm run celular

echo.
echo  La oficina se apago.
pause
