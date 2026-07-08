# Flutter Adaptive Scaler Example

Demo dashboard for the [`flutter_adaptive_scaler`](https://pub.dev/packages/flutter_adaptive_scaler) package.

## What it demonstrates

- Recommended `MaterialApp.builder` setup
- Responsive extensions: `.w`, `.h`, `.sp`, `.r`, `.i`, `.p`
- Live scale info card using `ScalerScope.of(context)`
- Real-time updates when resizing the window or rotating a device

## Run locally

From this `example` folder:

```bash
flutter pub get
flutter run
```

The example depends on the local package via:

```yaml
flutter_adaptive_scaler:
  path: ../
```

When using the published package instead, replace that with:

```yaml
flutter_adaptive_scaler: ^1.2.0
```

## Project structure

- `lib/main.dart` — demo dashboard and scaler setup
- `assets/images/` — banner and profile images used in the UI
- `assets/fonts/` — Google Sans font files
