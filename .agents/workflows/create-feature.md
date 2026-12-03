---
description: Scaffold a complete Clean Architecture feature for Cartly
---

# Create Feature Workflow

Follow these steps strictly in order when building a new feature in `lib/features/<feature_name>/`.

## Step 1: Clarify Scope

Before writing any code, confirm:

- Feature name (snake_case)
- Required entities and fields
- Data source type (Firestore, REST API, or Local Hive)
- Required user actions / use cases

## Step 2: Domain Layer (Pure Dart Only)

Create files inside `lib/features/<feature_name>/domain/`:

1. `entities/<entity>_entity.dart`: Immutable pure Dart classes (no Flutter, Firebase, or Dio imports).
2. `repositories/<feature>_repo.dart`: Abstract repository contract returning `Future<Either<Failure, T>>`.
3. `usecases/<action>_usecase.dart`: Single-responsibility use cases with a `call()` method. Skip boilerplate use cases only if explicitly instructed.

## Step 3: Data Layer

Create files inside `lib/features/<feature_name>/data/`:

1. `models/<entity>_model.dart`: Extend the corresponding Domain Entity and add `fromJson` / `toJson`.
2. `datasources/<feature>_remote_datasource.dart` (and local if needed): Abstract interface + concrete implementation. Throw typed exceptions on error.
3. `repositories/<feature>_repo_impl.dart`: Implement the Domain Repository, call DataSource, and catch exceptions to return `Left(ServerFailure(...))` or `Left(CacheFailure(...))`.

## Step 4: Presentation Layer

Create files inside `lib/features/<feature_name>/presentation/`:

1. `cubit/<feature>_state.dart`: Use Dart `sealed class` for states (`Initial`, `Loading`, `Success`, `Error`).
2. `cubit/<feature>_cubit.dart`: Depend only on Domain UseCases/Repos (never DataSources or Models).
3. `views/<feature>_view.dart` and `widgets/`: Provide the Cubit via `sl<...>()` and handle all sealed states exhaustively using `switch`.

## Step 5: Dependency Injection & Routing

1. Register DataSources, Repositories, and UseCases as `registerLazySingleton` in `lib/core/di/service_locator.dart`.
2. Register Cubits as `registerFactory` in `lib/core/di/service_locator.dart`.
3. Add the route in `lib/core/routing/app_router.dart` if the feature has a screen.

## Step 6: Verification

1. Run `flutter analyze` and fix any warnings or lint errors.

2. Confirm no imports violate Clean Architecture boundaries (Domain must not import Data or Presentation; Presentation must not import Data).
