import 'dart:math';

import 'package:flutter/widgets.dart';

/// Immutable scaling state for a single [ScalerScope] instance.
class ScalerData {
  /// Creates scaling data from base design dimensions and the current screen size.
  const ScalerData({
    required this.baseWidth,
    required this.baseHeight,
    required this.currentWidth,
    required this.currentHeight,
  });

  /// The horizontal dimension of the design reference (e.g. 375).
  final double baseWidth;

  /// The vertical dimension of the design reference (e.g. 812).
  final double baseHeight;

  /// The current screen or window width in logical pixels.
  final double currentWidth;

  /// The current screen or window height in logical pixels.
  final double currentHeight;

  /// The horizontal scale factor (`currentWidth / baseWidth`).
  double get scaleWidth => currentWidth / baseWidth;

  /// The vertical scale factor (`currentHeight / baseHeight`).
  double get scaleHeight => currentHeight / baseHeight;

  /// The text scale factor (`min(scaleWidth, scaleHeight)`).
  double get scaleText => min(scaleWidth, scaleHeight);

  /// Returns a copy with updated screen dimensions.
  ScalerData withSize(Size size) {
    return ScalerData(
      baseWidth: baseWidth,
      baseHeight: baseHeight,
      currentWidth: size.width,
      currentHeight: size.height,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ScalerData &&
        other.baseWidth == baseWidth &&
        other.baseHeight == baseHeight &&
        other.currentWidth == currentWidth &&
        other.currentHeight == currentHeight;
  }

  @override
  int get hashCode => Object.hash(
        baseWidth,
        baseHeight,
        currentWidth,
        currentHeight,
      );
}

/// Provides [ScalerData] to descendants and keeps extension-based scaling in sync.
///
/// This widget is created automatically by [FlutterAdaptiveScaler]. You normally
/// do not need to use it directly.
class ScalerScope extends InheritedWidget {
  /// Creates a [ScalerScope] with the given [data].
  const ScalerScope({
    super.key,
    required this.data,
    required super.child,
  });

  /// The scaling data exposed to this subtree.
  final ScalerData data;

  /// Returns the nearest [ScalerData], throwing a descriptive error if missing.
  static ScalerData of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ScalerScope>();
    if (scope == null) {
      throw FlutterError(
        'ScalerScope not found in context.\n'
        'Wrap your app with FlutterAdaptiveScaler before using .w, .h, .sp, '
        '.r, .i, or .p extensions.\n'
        'Example:\n'
        '  FlutterAdaptiveScaler(\n'
        '    builder: (context, child) => MaterialApp(home: MyHome()),\n'
        '  )',
      );
    }
    return scope.data;
  }

  /// Returns the nearest [ScalerData], or `null` if no scope is present.
  static ScalerData? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ScalerScope>()?.data;
  }

  @override
  bool updateShouldNotify(ScalerScope oldWidget) => data != oldWidget.data;
}

// Each host owns a distinct entry, even when two scopes have identical data.
class _ScaleEntry {
  _ScaleEntry(this.data);

  ScalerData data;
}

/// Maintains a stack of active [ScalerData] for extension-based scaling.
///
/// Hosts update their own entry without changing the order of nested scopes.
class ScalerBinding {
  ScalerBinding._();

  static final List<_ScaleEntry> _stack = <_ScaleEntry>[];

  /// Whether any [ScalerScope] is currently active.
  static bool get isInitialized => _stack.isNotEmpty;

  /// The active scaling data from the innermost [ScalerScope].
  static ScalerData get current {
    if (_stack.isEmpty) {
      throw FlutterError(
        'ScalerBinding is not initialized.\n'
        'Wrap your app with FlutterAdaptiveScaler before using .w, .h, .sp, '
        '.r, .i, or .p extensions.\n'
        'Example:\n'
        '  FlutterAdaptiveScaler(\n'
        '    builder: (context, child) => MaterialApp(home: MyHome()),\n'
        '  )',
      );
    }
    return _stack.last.data;
  }

  /// Pushes [data] onto the active scope stack.
  static void push(ScalerData data) => _stack.add(_ScaleEntry(data));

  /// Removes the topmost scope from the stack.
  static void pop() {
    if (_stack.isNotEmpty) {
      _stack.removeLast();
    }
  }

  /// Clears the scope stack.
  static void clear() => _stack.clear();
}

/// Keeps [ScalerBinding] synchronized with the nearest [ScalerScope].
class ScalerScopeHost extends StatefulWidget {
  /// Creates a host that manages the scope stack for [child].
  const ScalerScopeHost({
    super.key,
    required this.data,
    required this.child,
  });

  /// The scaling data for this subtree.
  final ScalerData data;

  /// The widget subtree that should use [data] for scaling.
  final Widget child;

  @override
  State<ScalerScopeHost> createState() => _ScalerScopeHostState();
}

class _ScalerScopeHostState extends State<ScalerScopeHost> {
  late final _ScaleEntry _entry;

  @override
  void initState() {
    super.initState();
    _entry = _ScaleEntry(widget.data);
    ScalerBinding._stack.add(_entry);
  }

  @override
  void didUpdateWidget(ScalerScopeHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    _entry.data = widget.data;
  }

  @override
  void dispose() {
    ScalerBinding._stack.remove(_entry);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScalerScope(
      data: widget.data,
      child: widget.child,
    );
  }
}
