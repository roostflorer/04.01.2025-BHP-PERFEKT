#!/bin/bash

# Neon Local Connect Setup Script
# Автоматизує налаштування Neon Local Connect Extension

set -e

echo "🚀 Neon Local Connect Setup Script"
echo "===================================="
echo ""

# Перевірити Docker
echo "✓ Перевіряю Docker..."
if ! command -v docker &> /dev/null; then
    echo "❌ Docker Desktop не встановлений!"
    echo "Завантажте з https://www.docker.com/products/docker-desktop"
    exit 1
fi

docker_running=$(docker ps > /dev/null 2>&1 && echo "true" || echo "false")
if [ "$docker_running" = "false" ]; then
    echo "❌ Docker не запущений. Запустіть Docker Desktop!"
    exit 1
fi

echo "✅ Docker запущений"
echo ""

# Перевірити Node.js
echo "✓ Перевіряю Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js не встановлений!"
    exit 1
fi

NODE_VERSION=$(node -v)
echo "✅ Node.js встановлений: $NODE_VERSION"
echo ""

# Встановити залежності
echo "✓ Встановлюю залежності..."
npm install
echo "✅ Залежності встановлені"
echo ""

# Перевірити PostgreSQL клієнт
echo "✓ Перевіряю psql..."
if ! command -v psql &> /dev/null; then
    echo "⚠️  psql не знайдений. Установіть PostgreSQL для доступу до PSQL з розширення."
    echo "   Це не критично, ви все одно зможете використовувати SQL Editor."
fi
echo ""

# Створити .env файл
echo "✓ Налаштовую змінні оточення..."
if [ ! -f ".env" ]; then
    cp packages/config/env/.env.example .env
    echo "✅ Створено .env файл з базовими налаштуваннями"
else
    echo "✅ .env файл вже існує"
fi
echo ""

echo "🎉 Налаштування завершено!"
echo ""
echo "Наступні кроки:"
echo "1. Відкрийте VS Code"
echo "2. Встановіть розширення 'Neon Local Connect' з маркетплейсу"
echo "3. Авторизуйтеся в розширенні"
echo "4. Виберіть проект та ветку"
echo ""
echo "Для деталей див. NEON_LOCAL_SETUP.md"
