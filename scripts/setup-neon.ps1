# Neon Local Connect Setup Script for Windows
# Автоматизує налаштування Neon Local Connect Extension

Write-Host "🚀 Neon Local Connect Setup Script (Windows)" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# Перевірити Docker
Write-Host "✓ Перевіряю Docker..." -ForegroundColor Yellow
$dockerExists = $null -ne (Get-Command docker -ErrorAction SilentlyContinue)
if (-not $dockerExists) {
    Write-Host "❌ Docker Desktop не встановлений!" -ForegroundColor Red
    Write-Host "Завантажте з https://www.docker.com/products/docker-desktop" -ForegroundColor Red
    exit 1
}

try {
    $null = docker ps
    Write-Host "✅ Docker запущений" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker не запущений. Запустіть Docker Desktop!" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Перевірити Node.js
Write-Host "✓ Перевіряю Node.js..." -ForegroundColor Yellow
$nodeExists = $null -ne (Get-Command node -ErrorAction SilentlyContinue)
if (-not $nodeExists) {
    Write-Host "❌ Node.js не встановлений!" -ForegroundColor Red
    exit 1
}

$nodeVersion = node -v
Write-Host "✅ Node.js встановлений: $nodeVersion" -ForegroundColor Green
Write-Host ""

# Встановити залежності
Write-Host "✓ Встановлюю залежності..." -ForegroundColor Yellow
npm install
Write-Host "✅ Залежності встановлені" -ForegroundColor Green
Write-Host ""

# Перевірити PostgreSQL клієнт
Write-Host "✓ Перевіряю psql..." -ForegroundColor Yellow
$psqlExists = $null -ne (Get-Command psql -ErrorAction SilentlyContinue)
if (-not $psqlExists) {
    Write-Host "⚠️  psql не знайдений. Установіть PostgreSQL для доступу до PSQL з розширення." -ForegroundColor Yellow
    Write-Host "   Це не критично, ви все одно зможете використовувати SQL Editor." -ForegroundColor Yellow
} else {
    $psqlVersion = psql --version
    Write-Host "✅ psql встановлений: $psqlVersion" -ForegroundColor Green
}
Write-Host ""

# Створити .env файл
Write-Host "✓ Налаштовую змінні оточення..." -ForegroundColor Yellow
$envPath = ".env"
$envExamplePath = "packages\config\env\.env.example"

if (-not (Test-Path $envPath)) {
    if (Test-Path $envExamplePath) {
        Copy-Item $envExamplePath $envPath
        Write-Host "✅ Створено .env файл з базовими налаштуваннями" -ForegroundColor Green
    } else {
        Write-Host "⚠️  .env.example не знайдений" -ForegroundColor Yellow
    }
} else {
    Write-Host "✅ .env файл вже існує" -ForegroundColor Green
}
Write-Host ""

Write-Host "🎉 Налаштування завершено!" -ForegroundColor Green
Write-Host ""
Write-Host "Наступні кроки:" -ForegroundColor Cyan
Write-Host "1. Відкрийте VS Code" -ForegroundColor White
Write-Host "2. Встановіть розширення 'Neon Local Connect' з маркетплейсу" -ForegroundColor White
Write-Host "3. Авторизуйтеся в розширенні" -ForegroundColor White
Write-Host "4. Виберіть проект та ветку" -ForegroundColor White
Write-Host ""
Write-Host "Для деталей див. NEON_LOCAL_SETUP.md" -ForegroundColor Yellow
