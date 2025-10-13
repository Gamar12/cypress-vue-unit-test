# n8n Agent для Cypress Testing

## Быстрый старт

### 1. Запуск n8n агента
```bash
# Запуск через скрипт
./start-n8n-agent.sh

# Или через Docker Compose
docker-compose up -d n8n
```

### 2. Доступ к интерфейсу
- URL: http://localhost:5678
- Логин: admin
- Пароль: admin123

### 3. Импорт workflow
1. Открой n8n интерфейс
2. Перейди в "Workflows"
3. Нажми "Import from file"
4. Выбери `cypress-automation-workflow.json`

### 4. Настройка уведомлений
1. В workflow найдите узлы Slack
2. Добавь свои Slack credentials
3. Или замени на другой тип уведомлений

## API Endpoints

### Запуск тестов
```bash
curl -X POST http://localhost:5678/webhook/cypress-tests \
  -H "Content-Type: application/json" \
  -d '{"branch": "main", "environment": "test"}'
```

### Ответ
```json
{
  "success": true,
  "message": "Tests passed",
  "tests": 15,
  "failures": 0,
  "duration": 12000
}
```

## Конфигурация

### Переменные окружения
- `N8N_BASIC_AUTH_USER` - пользователь для базовой аутентификации
- `N8N_BASIC_AUTH_PASSWORD` - пароль
- `WEBHOOK_URL` - URL для webhook'ов
- `N8N_METRICS` - включить метрики

### Настройка Slack
1. Создай Slack App
2. Получи Bot Token
3. Добавь в n8n Credentials

## Расширенные возможности

### 1. Параллельный запуск тестов
```json
{
  "id": "parallel-tests",
  "type": "n8n-nodes-base.executeCommand",
  "parameters": {
    "command": "cd /workspace && npm run cy:run -- --parallel --record"
  }
}
```

### 2. Отправка отчетов в S3
```json
{
  "id": "upload-reports",
  "type": "n8n-nodes-base.awsS3",
  "parameters": {
    "operation": "upload",
    "bucketName": "cypress-reports",
    "fileName": "report-{{ $now.format('YYYY-MM-DD-HH-mm-ss') }}.html"
  }
}
```

### 3. Интеграция с Jira
```json
{
  "id": "create-jira-ticket",
  "type": "n8n-nodes-base.jira",
  "parameters": {
    "operation": "create",
    "project": "TEST",
    "issueType": "Bug",
    "summary": "Cypress Test Failure: {{ $json.failures }} tests failed"
  }
}
```

## Мониторинг

### Логи
```bash
# Docker логи
docker-compose logs -f n8n

# Логи Cypress
docker-compose logs -f cypress-runner
```

### Метрики
- URL: http://localhost:5678/metrics
- Формат: Prometheus

## Troubleshooting

### Проблема: Webhook не работает
1. Проверь что n8n запущен на порту 5678
2. Убедись что webhook активен в workflow
3. Проверь логи n8n

### Проблема: Cypress тесты не запускаются
1. Проверь что все зависимости установлены
2. Убедись что путь к проекту правильный
3. Проверь права доступа к файлам

### Проблема: Уведомления не приходят
1. Проверь настройки Slack credentials
2. Убедись что бот добавлен в канал
3. Проверь формат сообщения