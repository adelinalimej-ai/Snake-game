Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  Сервер для просмотра 3D моделей" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Откройте в браузере:" -ForegroundColor White
Write-Host "  http://localhost:8000" -ForegroundColor Green
Write-Host ""
Write-Host "Нажмите Ctrl+C для остановки" -ForegroundColor Yellow
Write-Host ""

python -m http.server 8000
