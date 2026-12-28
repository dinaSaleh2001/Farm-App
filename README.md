# 🐔 Farm App

> A Flutter app, with an Arabic interface, that helps poultry farmers follow the state of their farm.

## ✨ Features

* 🌡️ **Weather:** shows the current temperature and weather icon from the OpenWeather API.
* 📈 **Flock health chart:** a line chart built from the health records returned by the farm backend.
* 💰 **Daily prices:** tables for chicks, poultry, raw materials and feed. These use sample data for now.
* ✉️ **Email verification:** requests a verification code from the backend and shows the result.

## 🚧 Status

This project is in progress. The notifications screen is still a placeholder, and the prices are not connected to an API yet.

## 🛠️ Tech Stack

* Flutter and Dart
* Cubit (`flutter_bloc`) for state management
* `http` and `dio` for REST APIs
* `fl_chart` for charts
* `flutter_screenutil` for responsive sizes

## 📁 Project Structure

```
lib/
├── core/utils/          # colors and constants
├── presentation/
│   ├── cubits/          # farm and verification state
│   ├── screens/         # home, prices, verification, notifications
│   └── widgets/         # reusable widgets
└── main.dart
```

## 🚀 Getting Started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3) and a free API key from [OpenWeather](https://home.openweathermap.org/api_keys).

1. Clone the project and install the packages:

```bash
git clone https://github.com/dinaSaleh2001/Farm-App.git
cd Farm-App
flutter pub get
```

2. Copy `env.example.json` to `env.json` and put your key in it. Git ignores `env.json`, so the key stays on your machine.

3. Run the app with the key:

```bash
flutter run --dart-define-from-file=env.json
```

Use the same option with `flutter build`.

## 👩‍💻 Developer

**Dina Saleh**

* GitHub: [dinaSaleh2001](https://github.com/dinaSaleh2001)
* LinkedIn: [Dina Saleh](https://www.linkedin.com/in/dina-saleh-a815b8249/)
