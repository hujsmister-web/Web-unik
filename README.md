# Video Uniqualizer

🎬 **Высокопроизводительное кросс-платформенное приложение для обработки и уникализации видео**

## ✨ Ключевые возможности

### 📹 Преобразование видео
- ✅ **Поворот** на произвольный угол
- ✅ **Добавление теней** с настройкой параметров
- ✅ **Масштабирование** видео
- ✅ **Регулировка** яркости, контраста, насыщенности

### 🎞️ Продвинутые эффекты
- ✅ **Хромакей (Chromakey)** - наложение видео с зеленым экраном
- ✅ **Размытие** с контролируемым радиусом
- ✅ **Многослойная композиция** видео

### ⚙️ Пакетная обработка
- ✅ **Массовая обработка** сотен видео по одному шаблону
- ✅ **Фоновая обработка** без блокировки интерфейса
- ✅ **Отслеживание прогресса** в реальном времени
- ✅ **Сохранение и загрузка** шаблонов

### 🚀 Производительность
- ✅ **GPU-ускорение** через FFmpeg
- ✅ **Аппаратное кодирование** (H.264, H.265, VP9)
- ✅ **Асинхронная обработка** с многопоточностью
- ✅ **Оптимизация памяти** для видео до 100MB
- ✅ **Кэширование** эффектов и промежуточных результатов

## 🛠️ Технологический стек

### Основной фреймворк
- **Flutter 3.13+** - кросс-платформенная разработка
- **Dart 3.0+** - язык программирования

### Обработка видео
- **FFmpeg Kit** - мощный обработчик видео
- **H.264/H.265 кодирование** - современное сжатие
- **VP9 кодирование** - альтернатива для веб

### Архитектура
- **Clean Architecture** с MVVM паттерном
- **Riverpod** - современное управление состоянием
- **GetIt** - сервис-локатор для DI
- **Go Router** - навигация

### Нативная оптимизация
- **iOS**: Metal API, AVFoundation, VideoToolbox
- **Android**: MediaCodec, OpenGL ES, GLES3
- **Планируется**: Web версия с WebAssembly

## 📋 Системные требования

- **SDK**: Flutter >= 3.13.0, Dart >= 3.0.0
- **iOS**: 11.0+
- **Android**: 5.0+ (API 21+)
- **ОП**: минимум 2GB RAM
- **Дисковое пространство**: 2GB для обработки видео

## 🚀 Быстрый старт

### Клонирование репозитория
```bash
git clone https://github.com/hujsmister-web/web-unik.git
cd web-unik
```

### Установка зависимостей
```bash
flutter pub get
```

### Запуск на Android
```bash
flutter run -d android
```

### Запуск на iOS
```bash
flutter run -d ios
```

### Запуск на Web (планируется)
```bash
flutter run -d chrome
```

## 📁 Структура проекта

```
lib/
├── core/
│   ├── di/                    # Dependency Injection
│   ├── models/                # Модели видео эффектов
│   └── constants/             # Константы приложения
├── data/
│   └── datasources/           # FFmpeg обработчик
├── domain/
│   ├── repositories/          # Интерфейсы репозиториев
│   └── usecases/              # Бизнес-логика
└── presentation/
    ├── providers/             # Riverpod состояние
    └── screens/               # UI экраны

android/
├── app/
│   └── build.gradle           # Android конфигурация
└── gradle/                    # Gradle скрипты

ios/
└── Runner.xcodeproj/          # iOS проект
```

## 💡 Примеры использования

### 1. Создание шаблона эффектов

```dart
final template = VideoTemplate(
  id: 'instagram_story',
  name: 'Instagram Story',
  description: 'Эффект для Instagram Stories',
  effects: [
    RotationEffect(
      angle: 5,
      startFrame: 0,
    ),
    ShadowEffect(
      offsetX: 3,
      offsetY: 3,
      blur: 2,
      opacity: 0.2,
      startFrame: 0,
    ),
  ],
  outputWidth: 1080,
  outputHeight: 1920,
  outputBitrate: 4500,
  fps: 30.0,
);
```

### 2. Обработка одного видео

```dart
final processResult = await ref.read(
  processVideoProvider(('path/to/video.mp4', template)).future,
);

print('Обработанное видео сохранено: $processResult');
```

### 3. Пакетная обработка видео

```dart
final videoPaths = [
  'video1.mp4',
  'video2.mp4',
  'video3.mp4',
];

final results = await ref.read(
  batchProcessProvider((videoPaths, template)).future,
);

print('Обработано ${results.length} видео');
```

## ⚙️ Оптимизация производительности

### GPU-ускорение
```dart
// Автоматически используется благодаря FFmpeg Kit
- iOS: VideoToolbox (встроенное аппаратное кодирование)
- Android: MediaCodec (встроенное аппаратное кодирование)
```

### Рекомендуемые параметры

| Разрешение | Bitrate | FPS | Кодек |
|-----------|---------|-----|-------|
| 720p | 2500k | 30 | h264 |
| 1080p | 5000k | 30 | h264 |
| 2K | 8000k | 30 | h265 |
| 4K | 15000k | 30 | h265 |

## 📊 Поддерживаемые эффекты

| Эффект | Параметры | Производительность | CPU | GPU |
|--------|-----------|-------------------|-----|-----|
| Rotation | angle | ⚡ Быстро | Low | Med |
| Shadow | offset, blur, opacity | ⚡ Быстро | Med | High |
| Chromakey | color, threshold | ⚡⚡ Среднее | High | High |
| Scale | factor | ⚡ Быстро | Low | Med |
| Brightness | value | ⚡ Быстро | Low | Low |
| Contrast | value | ⚡ Быстро | Low | Low |
| Saturation | value | ⚡ Быстро | Low | Low |
| Blur | radius | ⚡⚡ Среднее | Med | High |

## 🧪 Тестирование

```bash
# Unit тесты
flutter test

# Integration тесты
flutter test integration_test/

# Покрытие кода
flutter test --coverage
```

## 📈 Планы развити��

- [ ] Web версия с WebAssembly
- [ ] Desktop версия (Windows/macOS)
- [ ] Облачная обработка видео
- [ ] Библиотека предустановленных шаблонов
- [ ] Дополнительные эффекты (морфинг, виньетка, LUT)
- [ ] Поддержка 360° видео
- [ ] Экспорт в социальные сети
- [ ] Подписка на премиум эффекты

## 🤝 Вклад

Приветствуем pull requests! Для значительных изменений сначала откройте issue.

## 📝 Лицензия

MIT License - см. файл [LICENSE](LICENSE)

## 👤 Контакты

- **GitHub**: [@hujsmister-web](https://github.com/hujsmister-web)
- **Email**: support@uniqualizer.app

## 📞 Поддержка

Если у вас есть вопросы или проблемы:
1. Проверьте [FAQ](docs/FAQ.md)
2. Посмотрите [существующие issues](https://github.com/hujsmister-web/web-unik/issues)
3. [Создайте новый issue](https://github.com/hujsmister-web/web-unik/issues/new)

---

**Сделано с ❤️ для видео-создателей**
