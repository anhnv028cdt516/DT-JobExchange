@echo off
setlocal EnableExtensions
chcp 65001 >nul
title DT-JobExchange - Cai dat thu vien
cd /d "%~dp0"
echo ==================================================
echo       DT-JOBEXCHANGE - CAI DAT THU VIEN
echo ==================================================
echo.
if not exist package.json (echo [LOI] Khong tim thay package.json. Hay dat BAT trong thu muc goc du an.&pause&exit /b 1)
where node >nul 2>nul
if errorlevel 1 (echo [LOI] Chua cai Node.js 18 tro len. Tai tai https://nodejs.org/&pause&exit /b 1)
where npm >nul 2>nul
if errorlevel 1 (echo [LOI] Khong tim thay npm. Hay cai lai Node.js LTS.&pause&exit /b 1)
for /f "tokens=1 delims=v" %%V in ('node --version') do set "NODE_VERSION=%%V"
for /f "tokens=1 delims=." %%A in ("%NODE_VERSION%") do if %%A LSS 18 (echo [LOI] Can Node.js phien ban 18 tro len.&node --version&pause&exit /b 1)
echo [OK] Node.js:
node --version
echo [OK] npm:
npm --version
echo.
if not exist .env if exist .env.example (copy /y .env.example .env >nul&echo [OK] Da tao file .env.)
echo Dang tai va cai cac thu vien khai bao trong package.json...
echo Vui long giu ket noi Internet.
call npm install
if errorlevel 1 (echo [LOI] npm install that bai. Kiem tra Internet/proxy roi thu lai.&pause&exit /b 1)
if not exist node_modules\express (echo [LOI] Khong tim thay Express sau cai dat.&pause&exit /b 1)
echo.
echo [THANH CONG] Da cai dat thu vien.
echo Chay RUN_WINDOWS.bat de khoi dong ung dung.
pause
endlocal
