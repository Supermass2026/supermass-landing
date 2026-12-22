@echo off
title SuperMass web - construir pagina protegida
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 ( echo Falta Node.js en esta PC. Instalalo y vuelve a abrir este archivo. & pause & exit /b )
if not exist "node_modules" ( echo Instalando herramientas por unica vez... & call npm install --no-audit --no-fund )
node fuente\proteger.mjs
echo.
echo Listo. Ahora abre SUBIR.bat para publicarla.
pause
