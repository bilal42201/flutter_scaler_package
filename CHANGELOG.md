# CHANGELOG

## Unreleased

* Preserve the inner scale when the outer scaler changes and restore the
  updated outer scale when the inner widget is removed.

## 1.0.4

* Fixed `LateInitializationError` when extensions are used outside a scaler tree.
* Replaced global singleton with `ScalerScope` so nested scalers no longer overwrite each other.
* Added `FlutterAdaptiveScaler` widget (`FlutterScaler` remains as alias).
* Added `ScalerConfig.isInitialized` and clearer error messages.
* Lowered Dart SDK constraint to `^3.0.0`.
* Fixed README package name, import path, and setup examples.
* Updated example app to recommended `MaterialApp.builder` setup.
* Added widget tests and pub.dev metadata (`platforms`, `issue_tracker`, screenshots).
* Added `.pubignore` to exclude build artifacts from publication.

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
