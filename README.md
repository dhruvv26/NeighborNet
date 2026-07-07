# neighbornet

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# NeighborNet

NeighborNet is a Flutter application that allows users to report community issues, view them on a map, and manage authentication using Firebase.

---

## Prerequisites

- Flutter SDK
- Firebase CLI
- FlutterFire CLI

Install Firebase CLI

```bash
npm install -g firebase-tools
```

Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

---

## Clone the Project

```bash
git clone https://github.com/<your-username>/NeighborNet.git
cd NeighborNet
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Create a Firebase Project

1. Go to https://console.firebase.google.com
2. Create a new Firebase project.
3. Enable Authentication (Email/Password).
4. Create a Firestore Database.
5. Register an Android app.
6. Register a Web app.

---

## Login to Firebase

```bash
firebase login
```

---

## Configure FlutterFire

Run:

```bash
flutterfire configure
```

Select:

- Your Firebase project
- Android
- Web
- (Optional) iOS/macOS/Windows

This command automatically generates

```
lib/firebase_options.dart
```

---

## Android

Download

```
google-services.json
```

from Firebase Console and place it in

```
android/app/
```

---

## iOS (Optional)

Download

```
GoogleService-Info.plist
```

and place it inside

```
ios/Runner/
```

---

## Google Maps

Create a Google Maps API key and add it to

```
android/app/src/main/AndroidManifest.xml
```

and

```
web/index.html
```

---

## Run

```bash
flutter run
```
