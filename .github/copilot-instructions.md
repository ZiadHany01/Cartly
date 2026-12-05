# Cartly Repository Guidance

## Project state

Cartly is a Flutter 3 / Dart 3.11 mobile app for Android and iOS. The repository is an early scaffold: the implemented source currently consists of app/Firebase bootstrap, a splash screen, and a shared logo widget. The feature-first Clean Architecture layout, core dependencies, routing, DI, and REST/JWT stack described below are the intended project structure, not files that exist yet.

**Project overview:** Cartly is an Android and iOS Flutter e-commerce app using Firebase and REST APIs (Dio) with JWT authentication, built on feature-first Clean Architecture.

Do not claim that a feature or core subsystem exists until its implementation is present. When implementing a new feature, use the repository's documented target architecture rather than adding an unrelated pattern.

## Commands

Run commands from the repository root.

- Install dependencies: `flutter pub get`
- Run the app: `flutter run -d <device-id>`
- List available devices: `flutter devices`
- Full static analysis: `flutter analyze`
- Full test suite: `flutter test`
- Run one test file: `flutter test test/widget_test.dart`
- Run one named test: `flutter test test/widget_test.dart --plain-name "test name"`
- Android build: `flutter build apk`
- iOS build: `flutter build ios`
- Format Dart files: `dart format lib test`
- Format a specific file: `dart format lib/path/to/file.dart`

`flutter analyze` is the required lint gate and currently reports no issues. The existing `test/widget_test.dart` is still the generated counter test and does not match `MyApp`; replace or update it when changing app behavior.

Native asset configuration is driven by `pubspec.yaml`:

- Regenerate launcher icons: `dart run flutter_launcher_icons`
- Regenerate native splash assets: `dart run flutter_native_splash:create`

Android and iOS are the intended targets. `firebase_options.dart` supports Android and iOS only; web, macOS, Windows, and Linux are explicitly unsupported there.

## Architecture

The app entry point is `lib/main.dart`. It initializes Flutter bindings and Firebase, then starts `MyApp`, which currently uses `MaterialApp` directly with `SplashScreen` as `home`.

The intended feature-first Clean Architecture is:

```text
lib/
  core/
    di/service_locator.dart
    errors/exceptions.dart
    errors/failures.dart
    routing/app_router.dart
    theme/app_theme.dart
    utils/
    widgets/
  features/<feature>/
    data/
      datasources/
      models/
      repositories/
    domain/
      entities/
      repositories/
      usecases/
    presentation/
      cubit/
      views/
      widgets/
```

The data flow is `DataSource -> Repository implementation -> UseCase -> Cubit -> View`.

- `Presentation` depends inward on `Domain`; it must not import `Data`.
- `Domain` is pure Dart and must not import Flutter, Firebase, Dio, or presentation/data layers.
- Repository implementations catch typed data-layer exceptions and convert them to domain `Failure` values.
- Cubits depend on use cases or repository contracts, never data sources or models.
- Views provide Cubits through GetIt and handle each sealed state exhaustively.

The repository's detailed feature and debug workflows are in `.agents/workflows/create-feature.md` and `.agents/workflows/debug-issue.md`; follow them when the task matches one of those workflows.

## Key conventions

- Use snake_case filenames, PascalCase classes, camelCase members, and package imports beginning with `package:cartly/`.
- Check `lib/core/` and an existing feature first to reuse widgets and match established patterns.
- Keep presentation widgets stateless and constructor-driven when possible. Views own `BlocProvider`/screen composition; feature widgets own only their supplied UI.
- Use Cubit and sealed/abstract immutable states. The intended state shape is `Initial`, `Loading`, `Success`, and `Error`.
- Register data sources, repositories, and use cases as `registerLazySingleton`; register Cubits as `registerFactory` in `lib/core/di/service_locator.dart`.
- Add feature routes to `lib/core/routing/app_router.dart` and feature dependencies to `lib/core/di/service_locator.dart` as they are implemented.
- Domain models and entities must remain immutable and separate; data models should map to domain entities and own `fromJson`/`toJson`.
- `DataSource` implementations throw typed exceptions. Repository implementations map those exceptions to `Left(Failure)` while successful values return `Right(Entity)`.
- Use `const` constructors and `buildWhen`/sealed-state exhaustive handling where they prevent rebuild or missing-state issues.
- Pull all colors and text styles from `lib/core/theme/app_theme.dart` once that file exists; do not hardcode widget colors or text styles.
- Register new dependencies in `lib/core/di/service_locator.dart` and new routes in `lib/core/routing/app_router.dart`.
- Never add a new package or local-storage library without asking first.
- Do not add new packages or code-generation/local-storage dependencies without first asking. Do not add `freezed`, `json_serializable`, `injectable`, or `build_runner`.
- Do not use `setState`, event-driven Bloc, `print()`, or `dynamic`. Use Cubit and structured `debugPrint` when logging is necessary.
- Do not catch generic `Exception`; preserve and map specific data-layer exceptions to the project's failure types.
- Keep API endpoints, theme values, and strings out of widgets once core utilities/theme or routing/constants exist. Reuse `lib/core/theme/app_theme.dart` and shared widgets rather than duplicating brand styling.
- Never refactor or modify files outside the current task scope.
- Before fixing a bug, state the root cause, fix plan, and files to touch, then apply only the minimum change.
- After edits, run `dart analyze` or `flutter analyze` and ensure zero errors.

## Firebase and branding

`Firebase.initializeApp(...)` uses `lib/firebase_options.dart`, with separate Android and iOS configurations. The native Firebase files are `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`.

The shared brand mark is `CartlyLogo` in `lib/widgets/cartly_logo.dart`. It uses `CustomPainter`, Outfit through `GoogleFonts`, the dark `0xFF0F1115` base, and amber/gold brand colors. Preserve its constructor variants (`CartlyLogo.icon` and `CartlyLogo.lockup`) and theme-aware text color behavior.
