# VK Music Player (iOS, SwiftUI)

Шаблон iOS-приложения (SwiftUI) — музыкальный плеер с экраном входа VK, списком треков и экраном плеера.

> **Важно:** собрать подписанный `.ipa` на Windows нельзя (нужны macOS + Xcode + подпись Apple). В этом проекте есть готовый GitHub Actions workflow, который собирает **неподписанный** `.ipa` (артефакт) на macOS-раннере.

## Что внутри

- `SwiftUI` интерфейс: вход, список треков, плеер, мини-плеер.
- `AVPlayer` для воспроизведения (фоновой режим audio включён в Info.plist).
- `VKService` — место для реальной интеграции с VK (сейчас загружает демо-треки для проверки плеера).
- `project.yml` (XcodeGen) для генерации `.xcodeproj`.

## Почему нет "готовой" реальной музыки VK из коробки

Официальный API VK для аудио ограничен для сторонних приложений. Чтобы подключить реальную музыку, реализуйте загрузку треков/URL потоков в `Sources/Services/VKService.swift` (через ваш backend или разрешённую интеграцию) с соблюдением правил VK и законодательства.

## Как получить IPA через GitHub Actions (рекомендуется)

1. Создайте новый репозиторий на GitHub и залейте содержимое папки `VKMusicPlayer` в корень репозитория.
2. Убедитесь, что workflow лежит по пути `.github/workflows/build-ipa.yml` (он уже есть).
3. Откройте вкладку **Actions** → workflow **Build unsigned IPA** → **Run workflow**.
4. Скачайте артефакт `VKMusicPlayer-unsigned-ipa` — внутри будет `VKMusicPlayer-unsigned.ipa`.

> Неподписанный IPA нельзя установить напрямую. Для установки на iPhone используйте:
> - **AltStore** / **Sideloadly** (подписывают под вашим Apple ID, обычно срок 7 дней для бесплатного аккаунта), или
> - Apple Developer account (подпись через Xcode/CI).

## Сборка локально (macOS)

Требования: macOS, Xcode 15+, [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```bash
brew install xcodegen
cd VKMusicPlayer
xcodegen generate
open VKMusicPlayer.xcodeproj
```

Затем в Xcode выберите свой Team (Signing & Capabilities) и устройство, нажмите Run.

### Сборка unsigned IPA из терминала (macOS)

```bash
xcodegen generate
xcodebuild -project VKMusicPlayer.xcodeproj -scheme VKMusicPlayer -configuration Release \
  -sdk iphoneos -destination 'generic/platform=iOS' \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
  build DERIVED_DATA_PATH=build

mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/VKMusicPlayer.app Payload/
zip -qry VKMusicPlayer-unsigned.ipa Payload
```

## Структура

```
VKMusicPlayer/
  project.yml
  README.md
  .github/workflows/build-ipa.yml
  Resources/
    Info.plist
    Assets.xcassets/
  Sources/
    VKMusicPlayerApp.swift
    ContentView.swift
    Models/Track.swift
    Services/AudioPlayer.swift
    Services/VKService.swift
    Views/AuthView.swift
    Views/TrackListView.swift
    Views/PlayerView.swift
```

## Примечание по безопасности

Не встраивайте личные токены VK в исходный код и не публикуйте их в репозитории.
