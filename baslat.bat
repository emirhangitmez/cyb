@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist venv (echo Once kurulum.bat calistirin. & pause & exit /b 1)
venv\Scripts\python.exe manage.py migrate --noinput >nul
rem Tarayici, sunucu ayaga kalktiktan sonra acilsin
start "" /b cmd /c "timeout /t 4 >nul & start "" http://localhost:8000"
echo Uygulama (deneme modu) calisiyor: http://localhost:8000  - kapatmak icin bu pencereyi kapatin.
echo Not: Agdaki diger bilgisayarlar icin sunucu_kurulum.bat kullanin.
venv\Scripts\python.exe manage.py runserver 0.0.0.0:8000
