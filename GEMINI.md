# GEMINI.md

## Project Overview

**Cartly** is a Flutter E-Commerce mobile app targeting Android and iOS only.
It uses Firebase and REST APIs (Dio) with JWT authentication, built on Feature-First Clean Architecture.

## Architecture

Strict Clean Architecture per feature (`Presentation -> Domain <- Data`). Domain layer must remain pure Dart with zero Flutter or external SDK dependencies.

```text
lib/
├── core/
│   ├── di/service_locator.dart   # GetIt dependency registration
│   ├── errors/exceptions.dart    # Data-layer exceptions
│   ├── errors/failures.dart      # Domain/UI failures
│   ├── routing/app_router.dart   # GoRouter routes
│   ├── theme/app_theme.dart      # App colors, text styles, theme
│   ├── utils/                    # Helpers & constants
│   └── widgets/                  # Shared reusable widgets
└── features/<feature>/           # auth, cart, checkout, orders, profile, products
    ├── data/
    │   ├── datasources/          # <feature>_remote_datasource.dart
    │   ├── models/               # <feature>_model.dart
    │   └── repositories/         # <feature>_repo_impl.dart
    ├── domain/
    │   ├── entities/             # <feature>_entity.dart
    │   ├── repositories/         # <feature>_repo.dart (abstract)
    │   └── usecases/             # <action>_<feature>_usecase.dart
    └── presentation/
        ├── cubit/                # <feature>_cubit.dart, <feature>_state.dart
        ├── views/                # <feature>_view.dart
        └── widgets/              # feature-specific pure UI widgets
```

## Conventions

- Naming: snake_case files, PascalCase classes, camelCase members.
- Data Flow: DataSource throws custom exceptions (exceptions.dart) -> RepoImpl catches specific exceptions and returns Left(Failure) or Right(Entity) -> UseCase calls Repo -> Cubit folds Either and emits states.
- Models & Entities: Models live in data/models/ and extend (or map cleanly to) Domain Entities.
- States: Use sealed or abstract immutable state classes (Initial, Loading, Success, Error).
- UI Split: Views handle BlocProvider and screen layout; Widgets stay stateless, pure UI, taking data via constructor params.

## Do

- Check lib/core/ and an existing feature first to reuse widgets and match established patterns.
- Register new dependencies in lib/core/di/service_locator.dart and routes in lib/core/routing/app_router.dart.
- Use const constructors everywhere possible and buildWhen on BlocBuilder to prevent unnecessary rebuilds.
- Pull all colors and text styles from lib/core/theme/app_theme.dart.
- When fixing bugs: state Root Cause, Fix Plan, and Files to Touch first, then apply the minimum change.
- Run dart analyze after edits and ensure zero errors.

## Don't

- Never add new packages or local storage libraries without asking first.
- Never use code generation (freezed, json_serializable, injectable, build_runner).
- Never use setState or event-driven Bloc — use Cubit only.
- Never use print() or dynamic — specify explicit types and use structured logging/debugPrint.
- Never catch generic Exception without mapping to a specific Failure type.
- Never hardcode colors, text styles, or API endpoints inside widgets.
- Never refactor or modify files outside the current task scope.
