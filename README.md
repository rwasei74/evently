# 🎟️ Evently - Event Planning & Management App

<p align="center">
  <b>Evently</b> is a modern, responsive, and cross-platform event management mobile application built with <b>Flutter</b> and powered by <b>Firebase</b>. It allows users to seamlessly create, discover, filter, and manage personal and public events with real-time synchronization.
</p>

---

## 📱 App Screenshots & Visual Overview

<p align="center">
  <img src="docs/screenshots/01_onboarding.png" width="18%" alt="Onboarding / Personalization Screen" />
  &nbsp;&nbsp;
  <img src="docs/screenshots/02_login.png" width="18%" alt="Login Screen" />
  &nbsp;&nbsp;
  <img src="docs/screenshots/03_home.png" width="18%" alt="Home Screen" />
  &nbsp;&nbsp;
  <img src="docs/screenshots/04_favorites.png" width="18%" alt="Favorites Screen" />
  &nbsp;&nbsp;
  <img src="docs/screenshots/05_profile.png" width="18%" alt="Profile & Settings Screen" />
</p>

| # | Screen | Description |
|---|---|---|
| **1** | **Personalize Your Experience (Onboarding)** | Enables the user to choose their preferred **Language** (English / العربية) and **Theme** (Light / Dark Mode) right from the first launch before proceeding. |
| **2** | **Authentication (Login)** | Secure user sign-in using Firebase Authentication with email & password, password visibility toggle, forget password recovery, and sign-up redirection. |
| **3** | **Home & Categorized Feed** | Displays personalized user greeting, quick theme/language toggle in the app bar, categories filter bar (All, Sport, Birthday, etc.), and real-time list of events with dynamic illustrations. |
| **4** | **Favorites Feed** | Dedicated tab showcasing all events marked as favorite by the user with real-time sync and one-tap heart toggle. |
| **5** | **Profile & Settings** | Shows the logged-in user profile header with Route avatar, email details, and controls to toggle Dark Mode, switch application language, or securely log out. |

---

## ✨ Features

- 🔐 **Authentication & Authorization**:
  - Secure email & password Sign Up and Login with **Firebase Authentication**.
  - Password recovery (Forgot Password) flow.
  - Auto-login session retention and user profile management.

- 📅 **Event Management (CRUD)**:
  - **Create**: Add custom events with categories, date, time, title, and descriptions.
  - **Read**: Real-time event streams with instant UI updates via Firestore.
  - **Update**: Edit existing events dynamically.
  - **Delete**: Remove events with instant reflection across the app.
  - **Favorites**: Toggle favorite events and view them in a dedicated Favorites tab.

- 🏷️ **Categorized Experience**:
  - Filter events seamlessly by category (Sport, Birthday, Book Club, Exhibition, Meeting, All).
  - Dynamic assets and visuals mapped automatically based on category and current theme.

- 🌗 **Multi-Theme & Localization**:
  - Full **Light Mode** & **Dark Mode** support.
  - Multi-language support: **Arabic (العربية)** and **English** with RTL/LTR adaptability.

- ⚡ **Offline First & Auto-Seed**:
  - Seamless offline persistence backed by Firestore local cache.
  - Built-in sample events generator for new accounts.

---

## 🛠️ Built With

- **Framework**: [Flutter](https://flutter.dev/) (Dart SDK `^3.12.0`)
- **Backend & Database**:
  - [Firebase Core](https://firebase.google.com/)
  - [Firebase Authentication](https://firebase.google.com/products/auth)
  - [Cloud Firestore](https://firebase.google.com/products/firestore) (NoSQL Real-time DB)
- **State Management**: [Provider](https://pub.dev/packages/provider) (`ChangeNotifier`)
- **Typography & UI**: [Google Fonts (Poppins)](https://pub.dev/packages/google_fonts), Custom Assets, Material 3 & Cupertino Icons

---

## 📁 Project Structure

The project follows a clean, modular, and maintainable architecture:

```text
lib/
│
├── core/                         # Core configurations, services, and shared logic
│   ├── models/                   # Core models (e.g., UserModel)
│   ├── providers/                # State management providers
│   │   ├── app_config_provider.dart  # Theme and language state
│   │   ├── auth_provider.dart        # Firebase Auth state & user data
│   │   └── events_provider.dart      # Firestore events CRUD operations
│   ├── services/                 # Local preferences & persistent storage
│   │   └── shared_pref_services.dart
│   └── utils/                    # Colors, assets, strings, styles & routes
│       ├── app_assets.dart
│       ├── app_colors.dart
│       ├── app_routes.dart
│       ├── app_strings.dart
│       └── app_styles.dart
│
├── screens/                      # UI Screens & Feature widgets
│   ├── auth/                     # Authentication screens
│   │   ├── login_screen.dart
│   │   ├── register_screen.dart
│   │   └── forget_password_screen.dart
│   ├── events/                   # Event creation, editing, and details
│   │   ├── add_event_screen.dart
│   │   ├── edit_event_screen.dart
│   │   └── event_details_screen.dart
│   ├── home/                     # Main home screen & navigation tabs
│   │   ├── home_screen.dart
│   │   ├── models/               # EventModel
│   │   └── widgets/              # EventCard and modular UI widgets
│   └── splash/                   # Animated splash screen
│       └── splash_screen.dart
│
└── main.dart                     # App entry point & Firebase initialization
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
- Android Studio / VS Code with Flutter and Dart extensions.
- Configured Firebase project (with `google-services.json` for Android / `GoogleService-Info.plist` for iOS).

### Installation & Run

1. **Clone the repository**:
   ```bash
   git clone https://github.com/rwasei74/evently.git
   cd evently
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the project**:
   ```bash
   flutter run
   ```

---

## 👤 Author

Developed with ❤️ by **[rwasei74](https://github.com/rwasei74)**