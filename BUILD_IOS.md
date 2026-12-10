# MeshExpressive iOS — инструкция по сборке

## Что собрано

Полный порт клиента «Дневник МЭШ» (mesh_expressive 2.9.7) с Android на iOS (SwiftUI).
Дизайн и функционал перенесены с Android-источника. МЭШ IPA (3.96.10) использован
в качестве эталона дизайна.

## Содержимое проекта

```
MeshExpressive/
  MeshExpressiveApp.swift      # Точка входа, AppDelegate, TabView
  Theme/
    AppTheme.swift             # Цвета Material Design 3
    AppShapes.swift            # Формы компонентов
  Models/
    MeshModels.swift           # Модели данных
  Network/
    MeshApiService.swift       # URLSession слой
  Storage/
    SessionManager.swift       # UserDefaults, управление сессией
  Screens/
    AuthScreen.swift           # Вход (ЕСИА / МЭШ)
    DashboardScreen.swift      # Дашборд со статистикой
    MarksScreen.swift          # Оценки по предметам
    ScheduleScreen.swift       # Расписание уроков
    HomeworkScreen.swift       # Домашние задания
    SettingsScreen.swift       # Настройки (обновления отключены)
  .github/workflows/
    build.yml                  # Workflow для macOS-раннера
    ExportOptions.plist        # Настройки экспорта IPA
```

## Отключение проверки обновлений

- `MeshApiService.checkForUpdates()` — всегда возвращает `nil`, сетевой запрос к GitHub не выполняется.
- `SessionManager.isAutoUpdatesAndCounterEnabled` — зафиксировано в `false`.
- В `SettingsScreen` кнопка проверки обновлений заблокирована (`isEnabled: false`) с пометкой «Отключена по протоколу станции».

## Сборка локально (macOS + Xcode)

1. Установите Xcode 15+ из App Store.
2. Скопируйте папку MeshExpressive на Mac.
3. В Xcode: File → New → Project → App → SwiftUI, Swift.
4. Скопируйте все .swift файлы в проект.
5. В Assets.xcassets создайте Color Set с именами из AppTheme.swift.
6. Выберите команду (Team) и Bundle Identifier в настройках проекта.
7. Нажмите Cmd+B для сборки, или Cmd+R для запуска на симуляторе/устройстве.

## Сборка через GitHub Actions

1. Загрузите репозиторий на GitHub.
2. Убедитесь, что в репозитории есть папка .github/workflows/build.yml.
3. В настройках репозитория добавьте секреты при необходимости (Apple Developer аккаунт для подписи).
4. При пуш в main или ручном запуске workflow соберется .ipa и загрузится как артефакт.

## Отличия от Android-версии

| Компонент | Android | iOS (SwiftUI) |
|-----------|---------|---------------|
| UI | Jetpack Compose + Material 3 | SwiftUI + Material 3 цветовая схема |
| Сеть | OkHttp + Retrofit | URLSession |
| Хранение | DataStore / Room | UserDefaults |
| Язык | Kotlin | Swift |
| Сборка | Gradle | Xcode / xcodebuild |
| Проверка обновлений | GitHub API (APK) | Отключена |

## Стоимость по ресурсам

- Циклы компиляции iOS: средние
- Память: ~120–180 МБ в runtime
- Размер IPA: 15–25 МБ
- Трафик: только запросы к API МЭШ, проверка GitHub исключена