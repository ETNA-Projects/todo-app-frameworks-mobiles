# Todo App — Étude comparative multi-frameworks mobiles

Projet d'expérimentation (module FDI-LEEX) comparant le développement d'une application Todo List identique sur plusieurs frameworks mobiles : Flutter, React Native (Expo), React Native (CLI) et une quatrième approche.

## Objectif

Évaluer et comparer les performances, la productivité de développement et l'expérience utilisateur de différents frameworks de développement mobile à travers la réalisation d'une même application de gestion de tâches.

## Applications développées

| Dossier | Framework | Langage |
|---------|-----------|---------|
| `Flutter_To_Do_List/` | Flutter | Dart |
| `todo-app-expo/` | React Native (Expo) | JavaScript/TypeScript |
| `TodoAppNative/` | React Native CLI | JavaScript |
| `todolistapp/` | Flutter | Dart |

## Fonctionnalités communes

- Création de tâches
- Marquage de tâches comme terminées
- Suppression de tâches
- Interface utilisateur responsive

## Prérequis

### Flutter
- Flutter SDK >= 3.x
- Dart SDK

### React Native (Expo)
- Node.js >= 16
- Expo CLI (`npm install -g expo-cli`)

### React Native CLI
- Node.js >= 16
- Android Studio / Xcode
- React Native CLI

## Lancement

### Flutter
```bash
cd Flutter_To_Do_List  # ou todolistapp
flutter pub get
flutter run
```

### Expo
```bash
cd todo-app-expo
npm install
npm start
```

### React Native CLI
```bash
cd TodoAppNative
npm install
npm run android  # ou npm run ios
```

## Documentation

Le protocole d'expérimentation détaillé est disponible dans le fichier `Protocole_d_expérimentation_FDI-LEEX.docx.pdf`.
