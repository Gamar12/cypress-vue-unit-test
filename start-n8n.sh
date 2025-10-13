#!/bin/bash

# Скрипт для быстрого запуска n8n с агентами

echo "🚀 Запуск n8n с AI агентами..."

# Проверяем наличие .env файла
if [ ! -f .env ]; then
    echo "📝 Создаём .env файл из примера..."
    cp .env.example .env
    echo "⚠️  Не забудь добавить свои API ключи в .env файл!"
fi

# Создаём директории
mkdir -p workflows
mkdir -p data

# Копируем workflow файлы
echo "📋 Копируем примеры workflow..."
cp n8n-*.json workflows/ 2>/dev/null || echo "Workflow файлы уже на месте"

# Запускаем Docker Compose
echo "🐳 Запускаем Docker контейнеры..."
docker-compose up -d

echo "⏳ Ждём запуска сервисов..."
sleep 10

# Проверяем статус
echo "📊 Статус сервисов:"
docker-compose ps

echo ""
echo "✅ n8n запущен!"
echo "🌐 Открой http://localhost:5678 в браузере"
echo "👤 Логин: admin"
echo "🔑 Пароль: password (или из .env файла)"
echo ""
echo "📚 Импортируй workflow файлы из папки workflows/"
echo "🛠️  Настрой API ключи в Settings > Credentials"