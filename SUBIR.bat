@echo off
setlocal EnableDelayedExpansion
title SuperMass web - publicar
cd /d "%~dp0"
where git >nul 2>nul
if errorlevel 1 ( echo Falta Git en esta PC. & pause & exit /b )
git config http.postBuffer 524288000
git config http.version HTTP/1.1
git config http.lowSpeedLimit 0
git config http.lowSpeedTime 999999
git add index.html assets .nojekyll .gitignore
git commit -m "Actualizar pagina" 2>nul
set INTENTO=0
:otra
set /a INTENTO+=1
echo Subiendo a GitHub, intento !INTENTO! de 5...
git push origin HEAD
if not errorlevel 1 goto ok
if !INTENTO! lss 5 ( timeout /t 8 /nobreak >nul & goto otra )
echo.
echo No se pudo subir. Revisa tu internet y vuelve a abrir este archivo. No se borro nada en GitHub.
pause
exit /b
:ok
echo.
echo LISTO. GitHub Pages actualiza tu web sola en 1-2 minutos.
pause
