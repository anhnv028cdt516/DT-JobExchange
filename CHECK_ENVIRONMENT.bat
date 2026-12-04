@echo off
setlocal EnableExtensions
chcp 65001 >nul
title DT-JobExchange - Kiem tra moi truong
cd /d "%~dp0"
echo ==================================================
echo       DT-JOBEXCHANGE - KIEM TRA MOI TRUONG
echo ==================================================
echo.
set "NODE_OK=0"
where node >nul 2>nul
if errorlevel 1 (
  echo [THIEU] Node.js chua duoc cai dat hoac chua co trong PATH.
) else (
  echo [OK] Node.js:
  node --version
  echo [OK] npm:
  npm --version
  for /f "tokens=1 delims=v" %%V in ('node --version') do set "NODE_VERSION=%%V"
  for /f "tokens=1 delims=." %%A in ("%NODE_VERSION%") do if %%A GEQ 18 set "NODE_OK=1"
)
if exist package.json (echo [OK] Tim thay package.json.) else (echo [LOI] Khong tim thay package.json.)
if exist .env (echo [OK] Da co .env.) else (echo [INFO] Chua co .env; script cai dat se tao tu .env.example.)
echo.
if "%NODE_OK%"=="1" (echo Moi truong co ban dap ung yeu cau.) else (echo Hay cai Node.js LTS 18 tro len tai https://nodejs.org/ va mo lai CMD.)
echo.
pause
endlocal
