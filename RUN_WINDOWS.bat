@echo off
setlocal EnableExtensions
chcp 65001 >nul
title DT-JobExchange - Khoi dong
cd /d "%~dp0"
echo ==================================================
echo       DT-JOBEXCHANGE - KHOI DONG HE THONG
echo ==================================================
where node >nul 2>nul
if errorlevel 1 (echo [LOI] Chua cai Node.js 18 tro len: https://nodejs.org/&pause&exit /b 1)
if not exist node_modules\express (
  echo Chua co thu vien. Tu dong cai dat...
  call "%~dp0INSTALL_DEPENDENCIES.bat"
  if errorlevel 1 exit /b 1
)
if not exist .env if exist .env.example copy /y .env.example .env >nul
echo Dang khoi dong may chu...
echo Truy cap: http://localhost:3000
echo Nhan Ctrl+C trong cua so nay de dung may chu.
start "" http://localhost:3000
call npm start
pause
endlocal
