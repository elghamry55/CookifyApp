# Cookify App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Dio-00A98F?style=for-the-badge" alt="Dio" />
</p>

Cookify is a Flutter recipe browsing application that loads recipe data from the [DummyJSON Recipes API](https://dummyjson.com/recipes). Users can browse recipe cards, search by recipe name, and open a details screen.

## Features

- Retrieve recipe data from the DummyJSON API.
- Display recipes in a two-column grid with images and names.
- Search the displayed recipes by name.
- Open a dedicated recipe details screen.
- Show recipe ingredients and instructions.
- Display recipe rating, preparation time, and calories per serving.
- Show a loading animation while data is being fetched.

## Technology Stack

| Technology | Usage |
| --- | --- |
| Flutter & Dart | Mobile application development |
| Dio | HTTP requests |
| flutter_spinkit | Loading animation |
| DummyJSON Recipes API | Recipe data source |

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK compatible with the project's `pubspec.yaml`
- Android Studio, VS Code, or another Flutter-supported IDE

### Run locally

```bash
git clone https://github.com/elghamry55/CookifyApp.git
cd CookifyApp
flutter pub get
flutter run
```

## API

```
https://dummyjson.com/recipes
```

## Developer

**Mahmoud Elghamry** · Flutter Developer
