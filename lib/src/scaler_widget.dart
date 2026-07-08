import 'package:flutter/widgets.dart';

import 'scaler_scope.dart';

/// A wrapper widget that provides responsive scaling for the entire application.
///
/// This widget listens to screen size changes (orientation, window resize on
/// web/desktop) and recalculates scaling factors for its subtree.
///
/// **Recommended setup:** place this inside [MaterialApp.builder] so scaling
/// uses the final [MediaQuery] values from your app shell:
///
/// ```dart
/// MaterialApp(
///   builder: (context, child) => FlutterAdaptiveScaler(
///     child: child ?? const SizedBox.shrink(),
///   ),
///   home: const MyHomePage(),
/// )
/// ```
///
/// Alternatively, wrap [MaterialApp] with the [builder] pattern:
///
/// ```dart
/// FlutterAdaptiveScaler(
///   builder: (context, child) => MaterialApp(home: const MyHomePage()),
/// )
/// ```
class FlutterAdaptiveScaler extends StatelessWidget {
  /// A builder function that returns the child widget tree.
  ///
  /// This is the preferred way to use [FlutterAdaptiveScaler] when wrapping
  /// [MaterialApp], because it ensures the subtree rebuilds when screen size
  /// changes.
  final Widget Function(BuildContext, Widget?)? builder;

  /// An optional child widget. Used when [builder] is not provided.
  final Widget? child;

  /// The horizontal dimension of your design reference (e.g., in Figma or XD).
  /// Defaults to 375.
  final double baseWidth;

  /// The vertical dimension of your design reference (e.g., in Figma or XD).
  /// Defaults to 812.
  final double baseHeight;

  /// Creates a [FlutterAdaptiveScaler] widget.
  ///
  /// You must provide either a [builder] or a [child].
  /// [baseWidth] and [baseHeight] must be greater than zero.
  const FlutterAdaptiveScaler({
    super.key,
    this.builder,
    this.child,
    this.baseWidth = 375,
    this.baseHeight = 812,
  })  : assert(builder != null || child != null,
            'Either builder or child must be provided'),
        assert(baseWidth > 0, 'baseWidth must be greater than zero'),
        assert(baseHeight > 0, 'baseHeight must be greater than zero');

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final data = ScalerData(
      baseWidth: baseWidth,
      baseHeight: baseHeight,
      currentWidth: size.width,
      currentHeight: size.height,
    );

    return ScalerScopeHost(
      data: data,
      child: builder != null
          ? Builder(builder: (context) => builder!(context, child))
          : child!,
    );
  }
}

/// Backward-compatible alias for [FlutterAdaptiveScaler].
///
/// Prefer [FlutterAdaptiveScaler] for consistency with the package name.
typedef FlutterScaler = FlutterAdaptiveScaler;
