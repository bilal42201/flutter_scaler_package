import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_adaptive_scaler/flutter_adaptive_scaler.dart';

void main() {
  tearDown(ScalerConfig.reset);

  group('ScalerConfig', () {
    test('initialization and scaling factors', () {
      ScalerConfig.init(
        baseWidth: 375,
        baseHeight: 812,
        currentSize: const Size(750, 1624),
      );

      expect(ScalerConfig.isInitialized, isTrue);
      expect(ScalerConfig.scaleWidth, 2.0);
      expect(ScalerConfig.scaleHeight, 2.0);
      expect(ScalerConfig.scaleText, 2.0);

      expect(10.w, 20.0);
      expect(10.h, 20.0);
      expect(10.sp, 20.0);
      expect(10.r, 20.0);
      expect(10.i, 20.0);
      expect(10.p, 20.0);
    });

    test('min scaling for text', () {
      ScalerConfig.init(
        baseWidth: 375,
        baseHeight: 812,
        currentSize: const Size(750, 812),
      );

      expect(ScalerConfig.scaleWidth, 2.0);
      expect(ScalerConfig.scaleHeight, 1.0);
      expect(ScalerConfig.scaleText, 1.0);

      expect(10.w, 20.0);
      expect(10.h, 10.0);
      expect(10.sp, 10.0);
    });

    test('extensions throw a clear error when scaler is not initialized', () {
      expect(ScalerConfig.isInitialized, isFalse);
      expect(() => 10.w, throwsFlutterError);
    });
  });

  group('ScalerScope', () {
    testWidgets('maybeOf returns null outside a scaler tree', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: _MaybeProbe(),
        ),
      );

      expect(find.text('missing'), findsOneWidget);
    });
  });

  group('FlutterAdaptiveScaler', () {
    testWidgets('provides scaling inside the widget tree', (tester) async {
      await tester.pumpWidget(
        const FlutterAdaptiveScaler(
          baseWidth: 100,
          baseHeight: 200,
          child: _Probe(),
        ),
      );

      final context = tester.element(find.byType(_Probe));
      expect(ScalerScope.of(context).scaleWidth, greaterThan(0));

      await tester.pumpWidget(const SizedBox.shrink());
      expect(ScalerConfig.isInitialized, isFalse);
    });

    testWidgets('works inside MaterialApp.builder', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => FlutterAdaptiveScaler(
            baseWidth: 375,
            baseHeight: 812,
            child: child ?? const SizedBox.shrink(),
          ),
          home: const _Probe(),
        ),
      );

      final context = tester.element(find.byType(_Probe));
      expect(ScalerScope.of(context).baseWidth, 375);
      expect(ScalerConfig.isInitialized, isTrue);
    });

    testWidgets('rebuilds when the view size changes', (tester) async {
      await tester.pumpWidget(
        const FlutterAdaptiveScaler(
          baseWidth: 375,
          baseHeight: 812,
          child: _Probe(),
        ),
      );

      final element = tester.element(find.byType(_Probe));
      final initialWidth = ScalerScope.of(element).currentWidth;

      tester.view.physicalSize = const Size(1200, 2600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pump();

      final updatedWidth = ScalerScope.of(element).currentWidth;
      expect(updatedWidth, isNot(equals(initialWidth)));
      expect(updatedWidth, 1200.0);
    });

    testWidgets('nested scalers keep independent scale factors',
        (tester) async {
      const outerBaseWidth = 400.0;
      const innerBaseWidth = 200.0;

      await tester.pumpWidget(
        FlutterAdaptiveScaler(
          baseWidth: outerBaseWidth,
          baseHeight: 800,
          child: FlutterAdaptiveScaler(
            baseWidth: innerBaseWidth,
            baseHeight: 800,
            child: const _NestedProbe(),
          ),
        ),
      );

      final nestedElement = tester.element(find.byType(_NestedProbe));
      final innerData = ScalerScope.of(nestedElement);

      expect(innerData.baseWidth, innerBaseWidth);
      expect(ScalerConfig.scaleWidth, closeTo(innerData.scaleWidth, 0.0001));
    });

    testWidgets('updating the outer scaler preserves the active inner scale',
        (tester) async {
      Widget tree(double width, {bool nested = true}) {
        return MediaQuery(
          data: const MediaQueryData(size: Size(400, 800)),
          child: FlutterAdaptiveScaler(
            baseWidth: width,
            child: nested
                ? const FlutterAdaptiveScaler(
                    baseWidth: 200,
                    child: SizedBox(),
                  )
                : const SizedBox(),
          ),
        );
      }

      await tester.pumpWidget(tree(100));
      expect(1.w, 2);
      await tester.pumpWidget(tree(80));
      expect(1.w, 2);
      await tester.pumpWidget(tree(80, nested: false));
      expect(1.w, 5);
      await tester.pumpWidget(const SizedBox());
      expect(ScalerConfig.isInitialized, isFalse);
    });

    testWidgets('FlutterScaler alias works', (tester) async {
      await tester.pumpWidget(
        const FlutterScaler(
          child: _Probe(),
        ),
      );

      expect(find.byType(_Probe), findsOneWidget);
      expect(ScalerConfig.isInitialized, isTrue);
    });

    test('rejects non-positive base dimensions', () {
      expect(
        () =>
            FlutterAdaptiveScaler(baseWidth: 0, child: const SizedBox.shrink()),
        throwsAssertionError,
      );
      expect(
        () => FlutterAdaptiveScaler(
            baseHeight: -1, child: const SizedBox.shrink()),
        throwsAssertionError,
      );
    });
  });
}

class _Probe extends StatelessWidget {
  const _Probe();

  @override
  Widget build(BuildContext context) {
    ScalerScope.of(context);
    return const SizedBox.shrink();
  }
}

class _NestedProbe extends StatelessWidget {
  const _NestedProbe();

  @override
  Widget build(BuildContext context) {
    ScalerScope.of(context);
    return const SizedBox.shrink();
  }
}

class _MaybeProbe extends StatelessWidget {
  const _MaybeProbe();

  @override
  Widget build(BuildContext context) {
    final data = ScalerScope.maybeOf(context);
    return Text(data == null ? 'missing' : 'present');
  }
}
