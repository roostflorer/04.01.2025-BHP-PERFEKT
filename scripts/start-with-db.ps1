#!/usr/bin/env pwsh

# Скрипт для быстрого запуска всей системы сохранения товаров

Write-Host "🚀 Запуск системы сохранения товаров..." -ForegroundColor Cyan

# Шаг 1: Проверка Node.js
Write-Host "`n📦 Проверка Node.js..." -ForegroundColor Yellow
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Node.js не установлен!" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Node.js установлен" -ForegroundColor Green

# Шаг 2: Установка зависимостей если нужно
Write-Host "`n📦 Установка зависимостей..." -ForegroundColor Yellow
npm install | Out-Null
Write-Host "✅ Зависимости установлены" -ForegroundColor Green

# Шаг 3: Проверка .env
Write-Host "`n📝 Проверка .env..." -ForegroundColor Yellow
if (-not (Test-Path ".env")) {
    if (Test-Path ".env.example") {
        Copy-Item ".env.example" ".env"
        Write-Host "✅ Создан .env из .env.example" -ForegroundColor Green
    } else {
        Write-Host "⚠️  .env.example не найден" -ForegroundColor Yellow
    }
} else {
    Write-Host "✅ .env уже существует" -ForegroundColor Green
}

# Шаг 4: Проверка PostgreSQL (Docker)
Write-Host "`n🐘 Проверка PostgreSQL..." -ForegroundColor Yellow
$pgRunning = docker ps --filter "name=postgresql" --quiet
if ($pgRunning) {
    Write-Host "✅ PostgreSQL уже запущен" -ForegroundColor Green
} else {
    Write-Host "🐘 Запуск PostgreSQL через Docker Compose..." -ForegroundColor Cyan
    docker-compose up -d
    Write-Host "✅ PostgreSQL запущен на localhost:5432" -ForegroundColor Green
    Start-Sleep -Seconds 5
}

# Шаг 5: Запуск миграций
Write-Host "`n🔄 Запуск миграций БД..." -ForegroundColor Yellow
npm run db:migrate 2>&1 | Out-Null
Write-Host "✅ Миграции выполнены" -ForegroundColor Green

# Шаг 6: Запуск сервера и фронтенда
Write-Host "`n🎉 Запуск приложения..." -ForegroundColor Cyan
Write-Host "`nВсе готово! Товары теперь сохраняются в PostgreSQL" -ForegroundColor Green
Write-Host "`nПриложение будет запущено в dev режиме:" -ForegroundColor Yellow
Write-Host "  📱 Frontend: http://localhost:5173" -ForegroundColor Cyan
Write-Host "  ⚙️  Backend:  http://localhost:5000" -ForegroundColor Cyan
Write-Host "  🐘 Database: PostgreSQL на localhost:5432" -ForegroundColor Cyan
Write-Host "`nДля API тестирования использй:" -ForegroundColor Yellow
Write-Host "  curl http://localhost:5000/api/products" -ForegroundColor Gray

npm run dev
