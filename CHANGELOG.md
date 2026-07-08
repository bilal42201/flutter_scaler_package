# CHANGELOG

## 1.2.0

* Pub.dev readiness release targeting a full 160/160 package score.
* Added `platforms`, `issue_tracker`, and cleaned up `pubspec.yaml` metadata for pub.dev.
* Added `.pubignore` to exclude build artifacts, generated docs, and internal analysis files from publication.
* Formatted all Dart sources to satisfy the pub.dev static analysis formatter checks.
* Updated README and example project version references to `^1.2.0`.

## 1.1.1

* Added validation to reject non-positive `baseWidth` and `baseHeight` values.
* Updated the Flutter SDK constraint to `>=3.0.0`.
* Expanded tests for `MaterialApp.builder`, `ScalerScope.maybeOf`, and base dimension validation.
* Renamed the test entry file to `flutter_adaptive_scaler_test.dart`.
* Updated the example app to use the recommended `MaterialApp.builder` setup.
* Added a live scale info card in the example to demonstrate `ScalerScope.of(context)`.
* Aligned the example project dependencies and documentation with package v1.1.1.

## 1.1.0

* Replaced the global singleton with `ScalerScope` and `ScalerBinding` so nested scalers no longer overwrite each other.
* Added `ScalerData`, `ScalerScope`, and `ScalerScopeHost` for scoped, inherited scaling state.
* Added `FlutterAdaptiveScaler` as the primary widget name; `FlutterScaler` remains as a backward-compatible alias.
* Added `ScalerConfig.isInitialized` and clear `FlutterError` messages when extensions are used outside a scaler tree.
* Switched to `MediaQuery.sizeOf` for more reliable screen size reads.
* Lowered the Dart SDK constraint to `^3.0.0` for wider adoption.
* Rewrote the README with correct package name, import path, and setup examples.
* Added widget tests for resize behavior, nested scalers, and uninitialized extension usage.

## 1.0.3

* Uploaded demo video to showcase features.

## 1.0.2

* Added repository and homepage URLs pointing to GitHub.

## 1.0.1

* Fixed package description length to meet pub.dev requirements.
* Temporarily removed repository/homepage URLs until GitHub repo is created.

## 1.0.0

* Initial stable release of FlutterAdaptiveScaler.
* Automatic responsive scaling for fonts, sizes, padding, icons, and radius.
* Support for runtime orientation changes and window resizing (Web/Desktop).
* Easy-to-use extensions on `num` (`.w`, `.h`, `.sp`, `.r`, `.i`, `.p`).
* `FlutterScaler` wrapper widget with `builder` pattern for full reactivity.
* Example application demonstrating a professional responsive dashboard.
* Published by GreeLogix.
