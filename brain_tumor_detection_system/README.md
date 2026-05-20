# 🧠 NeuroScan AI — Brain Tumor Detection System

A professional Flutter application for AI-powered MRI brain tumor detection using a FastAPI backend.

---

## 📁 Folder Structure

```
brain_tumor_app/
├── pubspec.yaml                     ← Dependencies
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml      ← Camera/storage/internet permissions
└── lib/
    ├── main.dart                    ← App entry point, Provider setup
    ├── models/
    │   └── prediction_result.dart   ← API response data model
    ├── providers/
    │   └── detection_provider.dart  ← All business logic & state (ChangeNotifier)
    ├── screens/
    │   ├── splash_screen.dart       ← Animated launch screen
    │   └── home_screen.dart         ← Main detection screen
    ├── services/
    │   └── api_service.dart         ← FastAPI HTTP communication
    ├── utils/
    │   ├── app_theme.dart           ← Dark blue medical theme & colors
    │   └── app_constants.dart       ← API URLs, error strings, constants
    └── widgets/
        ├── app_header.dart          ← Top navigation bar
        ├── stats_row.dart           ← Accuracy/speed info chips
        ├── image_preview_card.dart  ← MRI image display card
        ├── upload_buttons.dart      ← Gallery & camera action buttons
        ├── result_card.dart         ← Animated prediction result card
        ├── loading_overlay.dart     ← Full-screen processing indicator
        └── error_banner.dart        ← Dismissible error notification
```

---

## 🚀 Setup & Installation

### 1. Prerequisites
- Flutter SDK ≥ 3.0.0
- Android emulator or physical device
- FastAPI backend running locally

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the FastAPI backend
Make sure your FastAPI server is running at:
```
http://localhost:8000
```
The app connects via `http://10.0.2.2:8000` (Android emulator's alias for localhost).

### 4. Run the app
```bash
flutter run
```

---

## 🔌 API Configuration

Edit `lib/utils/app_constants.dart` to change the backend URL:
```dart
static const String baseUrl = 'http://10.0.2.2:8000';
```

| Platform               | Address to use                  |
|------------------------|----------------------------------|
| Android Emulator       | `http://10.0.2.2:8000`          |
| iOS Simulator          | `http://localhost:8000`         |
| Physical device (LAN)  | `http://192.168.x.x:8000`      |

---

## 🏗️ Architecture

```
UI (Screens/Widgets)
       │
       │  context.watch / Consumer
       ▼
DetectionProvider (ChangeNotifier)
       │
       │  calls
       ▼
ApiService
       │
       │  HTTP multipart/form-data
       ▼
FastAPI Backend → PredictionResult model
```

### State Flow (DetectionState enum)
```
idle → imagePicked → loading → success
                             → error
```

### Provider Usage
- **No `setState` for business logic** — all state lives in `DetectionProvider`
- `Consumer<DetectionProvider>` used in home_screen for reactive rebuilds
- `context.read<DetectionProvider>()` used in button callbacks

---

## 📱 Features

| Feature                    | Status |
|----------------------------|--------|
| Splash screen with animation | ✅   |
| Pick from gallery           | ✅    |
| Capture from camera         | ✅    |
| MRI image preview           | ✅    |
| Upload to FastAPI           | ✅    |
| Loading overlay             | ✅    |
| Prediction result card      | ✅    |
| Confidence progress bar     | ✅    |
| Error handling              | ✅    |
| Timeout handling (30s)      | ✅    |
| Dark blue medical theme     | ✅    |
| Animated UI transitions     | ✅    |
| Responsive layout           | ✅    |

---

## 🔒 Permissions Required (Android)

| Permission                    | Purpose                        |
|-------------------------------|-------------------------------|
| `INTERNET`                    | API calls to FastAPI backend   |
| `CAMERA`                      | Capture MRI images             |
| `READ_EXTERNAL_STORAGE`       | Gallery access (Android ≤ 12) |
| `READ_MEDIA_IMAGES`           | Gallery access (Android 13+)  |

---

## 🎨 Theme Colors

| Token           | Hex       | Usage                      |
|-----------------|-----------|---------------------------|
| `primaryDark`   | `#0A1628` | Main background            |
| `primaryMid`    | `#0D1F3C` | Cards                      |
| `accentCyan`    | `#00D4FF` | Primary accent / highlights|
| `accentBlue`    | `#0066FF` | Buttons / gradients        |
| `accentGreen`   | `#00E5A0` | Healthy / no tumor         |
| `accentRed`     | `#FF4D6A` | Tumor detected / errors    |
| `textPrimary`   | `#E8F4FD` | Main text                  |
| `textSecondary` | `#7BA3CC` | Subtitles / hints          |

---

## ⚠️ Disclaimer

> This application is for **educational and research purposes only**.  
> It is **not** a medical diagnostic tool. Always consult a qualified  
> medical professional for any health-related decisions.
