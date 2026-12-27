<div align="center">

<img src="assets/branding/app_icon_full.png" alt="Cartly Logo" width="110" />

# Cartly

**Dark-themed Flutter e-commerce app built with Feature-First Clean Architecture and Cubit.**

![Status](https://img.shields.io/badge/Status-Work%20in%20Progress-F59E0B?style=flat-square)
![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat-square&logo=firebase&logoColor=black)

</div>

---

## Preview

<p align="center">
<img src="screenshots/preview.png" alt="Cartly UI Preview" width="100%" />
</p>

> **Note:** Cartly is actively under development. `main` stays clean and stable (currently covering branding, splash, dark theme, routing, DI, and Firebase Auth), while upcoming screens like Home are built on separate feature branches.

---

## Roadmap

- [x] App branding, custom launcher icon, and splash screen
- [x] Dark-mode theme (`AppTheme`)
- [x] Navigation (`GoRouter`) & dependency injection (`GetIt`)
- [x] Authentication flow with Firebase Auth & `AuthCubit`
- [ ] Home screen & product catalog (Cloud Firestore)
- [ ] Product details, categories, and search
- [ ] Shopping cart & wishlist
- [ ] Checkout & order history
- [ ] User profile & persisted settings
- [ ] Unit & widget test coverage

---

## Architecture

Each feature is self-contained under `lib/features/` and split into **Data**, **Domain**, and **Presentation** layers:

```text
lib/
├── core/
│   ├── di/                     # GetIt service locator
│   ├── routing/                # GoRouter config
│   └── theme/                  # Dark-mode theme
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── cubit/
│   │       ├── views/
│   │       └── widgets/
│   └── splash/
├── widgets/                    # Shared UI components
└── main.dart
```

---

## Tech Stack

| Category | Tools |
| :--- | :--- |
| **Framework** | Flutter `3.50.3` · Dart |
| **Architecture** | Feature-First Clean Architecture |
| **State Management** | `flutter_bloc` (Cubit) |
| **Dependency Injection** | `GetIt` |
| **Navigation** | `GoRouter` |
| **Backend & Auth** | Firebase Core · Firebase Auth · Cloud Firestore *(planned)* |
| **Testing** | `flutter_test` |

---

## Run Locally

1. **Clone and install dependencies**
   ```bash
   git clone [https://github.com/ZiadHany01/Cartly.git](https://github.com/ZiadHany01/Cartly.git)
   cd Cartly
   flutter pub get
   ```

2. **Generate Firebase configuration**
   Firebase config files (`firebase_options.dart`, `google-services.json`, `GoogleService-Info.plist`) are gitignored. Connect your own Firebase project from the root directory:
   ```bash
   firebase login
   flutterfire configure
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

---

## Author

**Ziad Hany** — Flutter Developer  
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](
