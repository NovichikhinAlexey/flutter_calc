# 🧮 Flutter Calculator App

[![Build Android APK](https://github.com/NovichikhinAlexey/flutter_calc/workflows/Build%20Android%20APK/badge.svg)](https://github.com/NovichikhinAlexey/flutter_calc/actions?query=workflow%3A%22Build+Android+APK%22)
[![Quality Check](https://github.com/NovichikhinAlexey/flutter_calc/workflows/Quality%20Check/badge.svg)](https://github.com/NovichikhinAlexey/flutter_calc/actions?query=workflow%3A%22Quality+Check%22)
[![Flutter](https://img.shields.io/badge/Flutter-3.19.0+-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.3.0+-blue.svg)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Современное приложение-калькулятор, разработанное на Flutter с использованием Material Design 3.

## ✨ Особенности

- **Полностью адаптивный интерфейс** - автоматически масштабируется под любой размер экрана
- **Material Design 3** - современный и красивый дизайн
- **Тактильная обратная связь** - вибрация при нажатии кнопок
- **Анимации** - плавные переходы и эффекты
- **Автоматическое переключение темы** - поддержка светлой и темной темы
- **Жесты** - свайп вправо для очистки, длительное нажатие для полной очистки

## 🚀 Функциональность

### Основные операции: 
- Сложение (+)
- Вычитание (-)
- Умножение (×)
- Деление (÷)
- Процент (%)
- Смена знака (±)
- Десятичные числа (.)

### Дополнительные возможности:
- Индикатор загрузки при вычислениях
- Отображение текущей операции
- Обработка ошибок (деление на ноль)
- Адаптивная раскладка для портретной и ландшафтной ориентации

## 📱 Поддерживаемые платформы

- ✅ Android (API 21+)
- ✅ iOS (iOS 11.0+)
- ✅ macOS (10.14+)
- ✅ Web (Chrome, Firefox, Safari)

## 🛠 Технологии

- **Flutter** - 3.19.0+
- **Dart** - 3.3.0+
- **Material Design 3** - современный дизайн-система
- **Responsive Design** - адаптивный макет

## 📦 Установка

### Требования:
- Flutter SDK 3.19.0 или выше
- Dart SDK 3.3.0 или выше
- Android Studio / VS Code
- Android SDK (для Android)
- Xcode (для iOS)

### Шаги установки:

1. **Клонируйте репозиторий:**
```bash
git clone https://github.com/NovichikhinAlexey/flutter_calc.git
cd flutter_calc
```

2. **Установите зависимости:**
```bash
flutter pub get
```

3. **Запустите приложение:**
```bash
flutter run
```

## 🏗 Сборка

### Android APK:
```bash
# Универсальный APK
flutter build apk --release

# Оптимизированные APK по архитектуре
flutter build apk --split-per-abi --release
```

### iOS:
```bash
flutter build ios --release
```

### Web:
```bash
flutter build web --release
```

## 📁 Структура проекта

```
lib/
├── main.dart              # Главный файл приложения
├── calculator_screen.dart  # Экран калькулятора
└── calculator_logic.dart   # Логика вычислений

test/
├── calculator_test.dart    # Тесты калькулятора
└── widget_test.dart       # Тесты виджетов

android/                    # Android-специфичные файлы
ios/                       # iOS-специфичные файлы
web/                       # Web-специфичные файлы
```

## 🎨 Дизайн

Приложение использует Material Design 3 с:
- Адаптивными цветами
- Динамическими размерами
- Плавными анимациями
- Тактильной обратной связью
- Автоматическим переключением темы

## 🔧 Настройка

### Адаптивные размеры:
Все размеры автоматически масштабируются на основе размера экрана:
- `displayPadding = screenHeight * 0.02`
- `buttonPadding = screenHeight * 0.015`
- `displayFontSize = screenHeight * 0.06`
- `buttonFontSize = screenHeight * 0.035`

### Цветовая схема:
- Основной цвет: синий (seedColor)
- Операции: оранжевый
- Очистка: красный
- Автоматическое переключение темы

## 🧪 Тестирование

```bash
# Запуск всех тестов
flutter test

# Запуск тестов с покрытием
flutter test --coverage
```

## 🚀 CI/CD Pipeline

Проект использует GitHub Actions для автоматизации:

### Автоматическая сборка APK:
- **При создании релиза** автоматически собираются APK файлы
- **Проверка качества кода** перед сборкой
- **Запуск тестов** для проверки функциональности
- **APK файлы прикрепляются** к релизу для скачивания

### Workflows:
- **Build Android APK** - сборка APK при релизах
- **Quality Check** - проверка качества при каждом push/PR

### Поддерживаемые архитектуры:
- `arm64-v8a` - современные устройства (рекомендуется)
- `armeabi-v7a` - старые устройства
- `x86_64` - эмуляторы Intel
- `universal` - универсальный APK

Подробнее см. [RELEASE_GUIDE.md](RELEASE_GUIDE.md)

## 📄 Лицензия

Этот проект распространяется под лицензией MIT.

## 👨‍💻 Автор

**Алексей Новичихин**
- GitHub: [@NovichikhinAlexey](https://github.com/NovichikhinAlexey)
- Проект: [flutter_calc](https://github.com/NovichikhinAlexey/flutter_calc)

## 🤝 Вклад в проект

Приветствуются Pull Request'ы! Для внесения изменений:

1. Форкните репозиторий
2. Создайте ветку для новой функции
3. Внесите изменения
4. Создайте Pull Request

## 📞 Поддержка

Если у вас есть вопросы или предложения, создайте Issue в репозитории.

---

⭐ **Не забудьте поставить звездочку репозиторию, если он вам понравился!**
