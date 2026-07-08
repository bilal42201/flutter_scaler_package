import 'package:flutter/widgets.dart';

import 'scaler_scope.dart';

/// A configuration class for managing scaling factors and screen dimensions.
///
/// This class exposes the active [ScalerData] from the nearest [ScalerScope].
/// Prefer wrapping your app with [FlutterAdaptiveScaler] instead of calling
/// [init] directly.
class ScalerConfig {
  ScalerConfig._();

  /// Whether a [ScalerScope] is currently active.
  static bool get isInitialized => ScalerBinding.isInitialized;

  /// The horizontal scale factor (`currentWidth / baseWidth`).
  static double get scaleWidth => ScalerBinding.current.scaleWidth;

  /// The vertical scale factor (`currentHeight / baseHeight`).
  static double get scaleHeight => ScalerBinding.current.scaleHeight;

  /// The text scale factor (`min(scaleWidth, scaleHeight)`).
  static double get scaleText => ScalerBinding.current.scaleText;

  /// Returns the current screen width.
  static double get currentWidth => ScalerBinding.current.currentWidth;

  /// Returns the current screen height.
  static double get currentHeight => ScalerBinding.current.currentHeight;

  /// Initializes scaling for tests or manual setup without widgets.
  ///
  /// In production code, use [FlutterAdaptiveScaler] instead.
  @visibleForTesting
  static void init({
    required double baseWidth,
    required double baseHeight,
    required Size currentSize,
  }) {
    ScalerBinding.clear();
    ScalerBinding.push(
      ScalerData(
        baseWidth: baseWidth,
        baseHeight: baseHeight,
        currentWidth: currentSize.width,
        currentHeight: currentSize.height,
      ),
    );
  }

  /// Updates the current screen dimensions for the active scope.
  ///
  /// This is primarily used by tests. [FlutterAdaptiveScaler] updates scope data
  /// automatically when the screen size changes.
  @visibleForTesting
  static void updateSize(Size size) {
    final current = ScalerBinding.current;
    ScalerBinding.pop();
    ScalerBinding.push(current.withSize(size));
  }

  /// Clears any active scaling state. Intended for tests only.
  @visibleForTesting
  static void reset() => ScalerBinding.clear();
}
