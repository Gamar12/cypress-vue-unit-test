# Настройка AI агентов в n8n

## Быстрый старт

1. **Запуск через Docker:**
```bash
./start-n8n.sh
```

2. **Ручной запуск:**
```bash
# Скопируй .env файл
cp .env.example .env

# Добавь свои API ключи в .env
# Запусти контейнеры
docker-compose up -d
```

## Типы агентов

### 1. Базовый AI агент (`n8n-agent-workflow.json`)
- Простой чат-бот
- Webhook триггер
- OpenAI интеграция

### 2. Агент с инструментами (`n8n-agent-with-tools.json`)
- Веб-поиск
- Калькулятор
- HTTP запросы
- Расширяемый набор инструментов

### 3. Агент с памятью (`n8n-agent-with-memory.json`)
- Запоминает контекст разговора
- Персонализация по user_id
- Buffer memory для истории

### 4. RAG агент (`n8n-rag-agent.json`)
- База знаний через векторное хранилище
- Поиск по документам
- Контекстные ответы

## Настройка API ключей

1. Зайди в n8n: http://localhost:5678
2. Settings → Credentials
3. Добавь нужные credentials:
   - OpenAI API
   - Anthropic API
   - Google AI API

## Импорт workflow

1. В n8n нажми "+" → "Import from file"
2. Выбери нужный JSON файл из папки workflows/
3. Настрой credentials для нод
4. Активируй workflow

## Тестирование

Отправь POST запрос на webhook:

```bash
curl -X POST http://localhost:5678/webhook/agent \
  -H "Content-Type: application/json" \
  -d '{"message": "Привет! Как дела?"}'
```

## Кастомизация

### Системные промпты
Измени `systemMessage` в нодах агентов для настройки поведения.

### Добавление инструментов
1. Добавь новый Tool нод
2. Подключи к агенту через ai_tool connection
3. Настрой описание и параметры

### Настройка памяти
- Buffer Memory - для коротких диалогов
- Vector Store Memory - для долгосрочной памяти
- Summary Memory - для сжатия истории

## Полезные ноды

- **@n8n/n8n-nodes-langchain.agent** - основной агент
- **@n8n/n8n-nodes-langchain.toolWebScraper** - веб-скрапинг
- **@n8n/n8n-nodes-langchain.toolCalculator** - вычисления
- **@n8n/n8n-nodes-langchain.memoryBufferWindow** - память
- **@n8n/n8n-nodes-langchain.vectorStoreRetriever** - поиск по базе

## Troubleshooting

### Агент не отвечает
- Проверь API ключи в credentials
- Убедись что webhook активен
- Посмотри логи: `docker-compose logs n8n`

### Медленные ответы
- Уменьши `maxIterations` в настройках агента
- Используй более быстрые модели (gpt-3.5-turbo)
- Оптимизируй системный промпт

### Ошибки памяти
- Проверь настройки sessionId
- Убедись что Redis запущен
- Очисти память: перезапусти контейнеры