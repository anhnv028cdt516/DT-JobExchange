@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
where powershell.exe >nul 2>&1
if errorlevel 1 (
  echo Khong tim thay Windows PowerShell.
  pause
  exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0GITHUB_UPLOADER_GUI.ps1"
if errorlevel 1 (
  echo.
  echo Ung dung ket thuc voi loi. Hay xem thong bao trong cua so.
  pause
)
endlocal
