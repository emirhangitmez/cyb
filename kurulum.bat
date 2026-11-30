@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Vardiya Takip deneme kurulumu basliyor...
python --version >nul 2>nul || (echo Python bulunamadi. python.org adresinden Python 3.11+ kurun ve "Add python.exe to PATH" kutusunu isaretleyin. & pause & exit /b 1)
if not exist venv (python -m venv venv || (echo HATA: sanal ortam olusturulamadi. & pause & exit /b 1))
venv\Scripts\python.exe -m pip install -r requirements.txt || (echo HATA: paketler kurulamadi. Internet baglantisini kontrol edin. & pause & exit /b 1)
venv\Scripts\python.exe manage.py migrate || (echo HATA: veritabani hazirlanamadi. & pause & exit /b 1)
venv\Scripts\python.exe manage.py ornek_kullanicilar || (echo HATA: ornek kullanicilar olusturulamadi. & pause & exit /b 1)
echo.
echo Kurulum tamam. Simdi baslat.bat ile uygulamayi acin.
pause
