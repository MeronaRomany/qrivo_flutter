# Qrivo

A simple and fast **QR Code generator** built with Flutter. Turn any text or link into a QR code in seconds, save it to your history, and share it with anyone. Supports **English** and **Arabic** (with full RTL layout).

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green)

---

## Screenshots

| Create | QR Result | Save Dialog | History | Search |
|:---:|:---:|:---:|:---:|:---:|
| ![Create](screenshots/create.png) | ![Result](screenshots/result.png) | ![Save](screenshots/save.png) | ![History](screenshots/history.png) | ![Search](screenshots/search.png) |

> Put your screenshots in a `screenshots/` folder at the project root and keep the file names above (or update the paths).

---

## Features

- **Generate QR codes** from plain text or URLs
- **Input validation** for text and links
- **Save QR codes** with a custom title (to the gallery and to a local database)
- **Share** the generated QR image with other apps
- **History screen** with all saved QR codes
- **Search** through saved codes by title or content
- **Delete** saved codes
- **Localization**: English and Arabic, switchable at runtime and remembered between launches
- **RTL support** for Arabic

---

## Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter / Dart |
| State management | `flutter_bloc` (Cubit) |
| QR generation | `qr_flutter` |
| Localization | `easy_localization` |
| Local database | Floor (SQLite) |
| Date formatting | `intl` |
| App icon | `flutter_launcher_icons` |

---

## Project Structure

```
lib/
├── core/
│   └── config/
│       ├── theme/            # Colors and app theme
│       └── route_manager.dart
├── screen/
│   ├── create_qr_code/       # Create QR screen
│   ├── display_qr_code/      # QR result screen
│   ├── history_qr_code/      # History screen + Cubit
│   ├── save_qr_local/        # Entities and DAO
│   ├── settings/             # Settings (language)
│   ├── view_model/           # Save, share and print helpers
│   └── widgets/              # Reusable widgets
└── main.dart

assets/
├── images/
└── translations/
    ├── en.json
    └── ar.json
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.32 or higher recommended)
- Android Studio or VS Code
- An emulator or a physical device

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/qrivo.git

# 2. Go to the project folder
cd qrivo

# 3. Install dependencies
flutter pub get

# 4. (If the project uses code generation, e.g. Floor)
dart run build_runner build --delete-conflicting-outputs

# 5. Run the app
flutter run
```

---

## Localization

Translations live in `assets/translations/` as JSON files.

To add a new language:

1. Create a new file, e.g. `assets/translations/fr.json`.
2. Copy the keys from `en.json` and translate the values.
3. Add the locale to `supportedLocales` in `main.dart`:

```dart
supportedLocales: const [Locale('en'), Locale('ar'), Locale('fr')],
```

4. Add the language option in the Settings screen.

Usage in code:

```dart
Text('create_qr.headline'.tr())
```

---

## App Icon

The launcher icon is generated with `flutter_launcher_icons`. After changing the image in `pubspec.yaml`, run:

```bash
dart run flutter_launcher_icons
```

---



## Contributing

Contributions are welcome!

1. Fork the project
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m "Add amazing feature"`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

## Author

Merona Romany

- GitHub: [@your-username](https://github.com/your-username)
- LinkedIn: [your-profile](https://linkedin.com/in/your-profile)
