---
description: Systematically diagnose and fix bugs across Clean Architecture layers
---

# Debug Issue Workflow

Do NOT edit code immediately. Follow this diagnostic order:

## Step 1: Capture Context

1. Read the full error message, stack trace, or unexpected behavior.
2. Identify which feature and layer are likely involved (`Presentation`, `Domain`, `Data`, or `Core/DI`).

## Step 2: Trace the Flow

Inspect files along the exact execution path:

- **UI / View** -> Is `BlocProvider` / `BlocBuilder` listening to the right Cubit and handling all states?

- **Cubit** -> Are states emitted properly? Is `isClosed` checked for async emissions if needed?
- **UseCase / Repo** -> Are `Either` failures handled without swallowing errors?
- **DataSource / Model** -> Check null safety in `fromJson`, type casting (`num` to `double`), or Firestore field names.
- **DI (`service_locator.dart`)** -> Is every dependency registered in the right order, and is the Cubit a `Factory` (not Singleton)?

## Step 3: Explain Root Cause First

State clearly in 2–4 lines:

- What is failing and why.
- Which exact file(s) need changes.

## Step 4: Apply Minimal Fix

- Fix only the root cause without refactoring unrelated code.
- Keep Clean Architecture boundaries intact (never bypass the Repo or put parsing logic in the UI as a quick hack).

## Step 5: Verify

1. Run `flutter analyze` to ensure no new issues were introduced.
2. Run relevant unit tests (`flutter test`) if they exist, or suggest a quick test case that prevents this bug from returning.
