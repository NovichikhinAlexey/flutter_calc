# 🔧 Настройка MCP (Model Context Protocol) в Cursor

Это руководство поможет настроить MCP серверы для расширения возможностей AI агента в Cursor.

## 🚀 Что такое MCP?

**Model Context Protocol (MCP)** - это протокол, который позволяет AI агентам взаимодействовать с внешними серверами для получения дополнительной информации, поиска в интернете, работы с файлами и многого другого.

## 📦 Установленные MCP серверы

### 1. **tavily-mcp** - Умный веб-поиск (Рекомендуется)
- **Команда**: `tavily-mcp`
- **Функции**: AI-поиск, техническая документация, RAG
- **Установка**: `npm install -g tavily-mcp`
- **API ключ**: Требуется Tavily API ключ

### 2. **brave-search-mcp** - Приватный поиск
- **Команда**: `brave-search-mcp`
- **Функции**: Поиск по веб, изображениям, новостям
- **Установка**: `npm install -g brave-search-mcp`
- **API ключ**: Требуется Brave Search API ключ

### 3. **websearch-mcp** - Базовый веб-поиск
- **Команда**: `websearch-mcp`
- **Функции**: Поиск в интернете, получение актуальной информации
- **Установка**: `npm install -g websearch-mcp`
- **API ключ**: Не требуется

### 4. **mcp-server-filesystem** - Работа с файлами
- **Команда**: `mcp-server-filesystem`
- **Функции**: Чтение, запись, поиск файлов
- **Установка**: `npm install -g @modelcontextprotocol/server-filesystem`

## ⚙️ Конфигурация

Файл конфигурации находится в `.cursor/mcp-config.json`:

```json
{
  "mcpServers": {
    "tavily-search": {
      "command": "tavily-mcp",
      "args": [],
      "env": {
        "TAVILY_API_KEY": "your-tavily-api-key-here"
      }
    },
    "brave-search": {
      "command": "brave-search-mcp",
      "args": [],
      "env": {
        "BRAVE_API_KEY": "your-brave-api-key-here"
      }
    },
    "web-search": {
      "command": "websearch-mcp",
      "args": [],
      "env": {}
    },
    "filesystem": {
      "command": "mcp-server-filesystem",
      "args": ["."],
      "env": {}
    }
  }
}
```

## 🔑 Получение API ключей

### **Tavily API (Рекомендуется):**
1. Перейдите на [tavily.com](https://tavily.com)
2. Зарегистрируйтесь и получите бесплатный API ключ
3. Вставьте ключ в `TAVILY_API_KEY`

### **Brave Search API:**
1. Перейдите на [brave.com/search/api](https://brave.com/search/api)
2. Зарегистрируйтесь и получите API ключ
3. Вставьте ключ в `BRAVE_API_KEY`

## 🔧 Настройка в Cursor

### 1. **Откройте настройки Cursor**
- **Cmd+,** или **Cursor** → **Preferences** → **Settings**

### 2. **Найдите раздел MCP**
- В поиске введите "MCP" или "Model Context Protocol"

### 3. **Добавьте конфигурацию**
- Скопируйте содержимое из `.cursor/mcp-config.json`
- Вставьте в настройки MCP

### 4. **Перезапустите Cursor**
- Закройте и откройте Cursor заново

## 🎯 Возможности после настройки

### **Умный поиск (Tavily):**
- AI-поиск технической документации
- RAG (Retrieval-Augmented Generation)
- Качественные результаты для разработчиков
- Понимание контекста запросов

### **Приватный поиск (Brave):**
- Поиск по веб, изображениям, новостям
- Без отслеживания и рекламы
- Хорошо для технической документации
- Множественные источники информации

### **Базовый поиск (WebSearch):**
- Поиск в интернете
- Получение актуальной информации
- Работает без API ключей
- Универсальный поиск

### **Работа с файлами:**
- Анализ структуры проекта
- Поиск по коду
- Чтение конфигурационных файлов
- Создание новых файлов

## 🚨 Решение проблем

### **MCP сервер не запускается:**
1. Проверьте, что сервер установлен глобально
2. Убедитесь, что команда доступна в PATH
3. Проверьте права доступа

### **Ошибки подключения:**
1. Перезапустите Cursor
2. Проверьте конфигурацию
3. Убедитесь, что порты не заняты

### **Сервер не отвечает:**
1. Проверьте логи Cursor
2. Убедитесь, что сервер запущен
3. Проверьте настройки безопасности

## 📚 Полезные команды

### **Проверка установки:**
```bash
# Проверка tavily-mcp
tavily-mcp --help

# Проверка brave-search-mcp
brave-search-mcp --help

# Проверка websearch-mcp
websearch-mcp --help

# Проверка filesystem сервера
mcp-server-filesystem --help
```

### **Обновление серверов:**
```bash
npm update -g tavily-mcp
npm update -g brave-search-mcp
npm update -g websearch-mcp
npm update -g @modelcontextprotocol/server-filesystem
```

## 🔗 Дополнительные ресурсы

- [Model Context Protocol](https://modelcontextprotocol.io/)
- [MCP GitHub](https://github.com/modelcontextprotocol)
- [Cursor Documentation](https://cursor.sh/docs)

## ✨ Примеры использования

После настройки MCP AI агент сможет:

1. **Искать актуальную документацию** Flutter
2. **Анализировать код** с помощью внешних источников
3. **Получать информацию** о последних обновлениях
4. **Работать с файлами** проекта более эффективно
5. **Предлагать решения** на основе актуальной информации

---

🎉 **Удачной настройки MCP!**
