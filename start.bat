@echo off
cd /d "%~dp0"
echo ======================================
echo   Сервер для просмотра 3D моделей
echo ======================================
echo.
echo Открываю каталог в браузере...
echo.
start http://localhost:8000/
echo Нажмите Ctrl+C для остановки сервера
echo.
python -m http.server 8000
pause
