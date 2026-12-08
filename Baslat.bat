@echo off
chcp 65001 >nul
title My Collection Room Baslatici

echo ==========================================
echo   My Collection Room hazirlaniyor...
echo ==========================================

where node >nul 2>nul
if %errorlevel% neq 0 (
  echo HATA: Bilgisayarda Node.js kurulu degil.
  echo Lutfen https://nodejs.org adresinden LTS surumunu kurup tekrar deneyin.
  pause
  exit /b
)

if not exist "node_modules" (
  echo Ilk kez calistiriliyor, gerekli paketler kuruluyor...
  call npm install
  if %errorlevel% neq 0 (
    echo HATA: Paket kurulumu basarisiz oldu.
    pause
    exit /b
  )
)

echo Uygulama baslatiliyor... Tarayicida acilan pencereyi kontrol edin.
start "" "http://localhost:5173"
call npm run dev
pause