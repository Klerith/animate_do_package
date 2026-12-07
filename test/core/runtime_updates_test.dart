import 'package:animate_do/animate_do.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/harness.dart';

/// Tests for configuration changes applied after `initState` (the parent
/// rebuilds the animation widget with different parameters).
void main() {
  group('animation-specific parameters', () {
    testWidgets('changing `from` updates the running tween', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(double from) => wrap(
            FadeInUp(
              from: from,
              curve: Curves.linear,
              manualTrigger: true,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(100));
      expectVisual(tester, dy: 100);
      await tester.pumpWidget(build(40));
      expectVisual(tester, dy: 40);
      c!.value = 0.5;
      await tester.pump();
      expectVisual(tester, dy: 20);
    });

    testWidgets('changing `curve` updates the running tween', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Curve curve) => wrap(
            MoveTo(
              right: 100,
              curve: curve,
              manualTrigger: true,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(Curves.linear));
      c!.value = 0.5;
      await tester.pump();
      expectVisual(tester, dx: 50);
      await tester.pumpWidget(build(Curves.easeIn));
      expectVisual(tester, dx: 100 * Curves.easeIn.transform(0.5));
    });

    testWidgets('rebuilding disposes the previous CurvedAnimations', (WidgetTester tester) async {
      int live = 0;
      void listener(ObjectEvent event) {
        if (event.object is! CurvedAnimation) return;
        if (event is ObjectCreated) live++;
        if (event is ObjectDisposed) live--;
      }

      FlutterMemoryAllocations.instance.addListener(listener);
      addTearDown(() => FlutterMemoryAllocations.instance.removeListener(listener));

      Widget build(double from) => wrap(FadeInUp(from: from, child: testChild()));
      await tester.pumpWidget(build(100));
      final int afterFirstBuild = live;
      expect(afterFirstBuild, greaterThan(0));
      for (int i = 0; i < 20; i++) {
        await tester.pumpWidget(build(100.0 + i));
      }
      expect(live, afterFirstBuild, reason: 'old curves are disposed on rebuild');
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      expect(live, 0, reason: 'every curve is disposed with the widget');
    });
  });

  group('callbacks', () {
    testWidgets('onFinish replaced mid-animation calls the latest callback', (WidgetTester tester) async {
      final List<String> calls = <String>[];
      Widget build(String tag) => wrap(
            FadeIn(
              duration: testDuration,
              onFinish: (AnimateDoDirection d) => calls.add(tag),
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build('first'));
      await tester.pump(testDuration ~/ 2);
      await tester.pumpWidget(build('second'));
      await tester.pumpAndSettle();
      expect(calls, <String>['second']);
    });

    testWidgets('onFinish added after initState is called', (WidgetTester tester) async {
      AnimateDoDirection? direction;
      await tester.pumpWidget(wrap(FadeIn(duration: testDuration, child: testChild())));
      await tester.pumpWidget(
        wrap(
          FadeIn(
            duration: testDuration,
            onFinish: (AnimateDoDirection d) => direction = d,
            child: testChild(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(direction, AnimateDoDirection.forward);
    });

    testWidgets('onLoop replaced while looping calls the latest callback', (WidgetTester tester) async {
      final List<String> calls = <String>[];
      Widget build(String tag) => wrap(
            Pulse(
              infinite: true,
              duration: testDuration,
              loopDelay: testDuration,
              onLoop: () => calls.add(tag),
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build('first'));
      await tester.pump(testDuration ~/ 2);
      await tester.pumpWidget(build('second'));
      await tester.pump(testDuration);
      expect(calls, <String>['second']);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });
  });

  group('infinite / loopDelay / delay changes', () {
    Widget spin({
      bool infinite = true,
      Duration loopDelay = Duration.zero,
      Duration delay = Duration.zero,
      AnimateDoControllerCallback? controller,
      AnimateDoLoopCallback? onLoop,
    }) {
      return wrap(
        Spin(
          infinite: infinite,
          loopDelay: loopDelay,
          delay: delay,
          duration: testDuration,
          controller: controller,
          onLoop: onLoop,
          child: testChild(),
        ),
      );
    }

    testWidgets('infinite true -> false finishes the current cycle and stops', (WidgetTester tester) async {
      AnimationController? c;
      int finishes = 0;
      await tester.pumpWidget(
        wrap(
          Spin(
            infinite: true,
            duration: testDuration,
            controller: (AnimationController x) => c = x,
            onFinish: (AnimateDoDirection d) => finishes++,
            child: testChild(),
          ),
        ),
      );
      await tester.pump(testDuration * 2.5);
      final double mid = c!.value;
      expect(mid, greaterThan(0));

      await tester.pumpWidget(
        wrap(
          Spin(
            duration: testDuration,
            controller: (AnimationController x) => c = x,
            onFinish: (AnimateDoDirection d) => finishes++,
            child: testChild(),
          ),
        ),
      );
      expect(c!.value, closeTo(mid, tolerance), reason: 'no jump back to 0');
      await tester.pumpAndSettle();
      expect(c!.value, 1);
      expect(c!.isAnimating, isFalse);
      expect(finishes, 1);
    });

    testWidgets('infinite false -> true after completion starts looping', (WidgetTester tester) async {
      AnimationController? c;
      void grab(AnimationController x) => c = x;
      await tester.pumpWidget(spin(infinite: false, controller: grab));
      await tester.pumpAndSettle();
      expect(c!.isAnimating, isFalse);

      await tester.pumpWidget(spin(controller: grab));
      await tester.pump(testDuration * 3);
      expect(c!.isAnimating, isTrue);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('loopDelay 0 -> non-zero pauses after the current cycle', (WidgetTester tester) async {
      AnimationController? c;
      int loops = 0;
      void grab(AnimationController x) => c = x;
      await tester.pumpWidget(spin(controller: grab, onLoop: () => loops++));
      await tester.pump(testDuration * 1.5);

      await tester.pumpWidget(
        spin(controller: grab, loopDelay: testDuration * 5, onLoop: () => loops++),
      );
      await tester.pump(testDuration ~/ 2 + const Duration(milliseconds: 5));
      expect(loops, 1);
      expect(c!.isAnimating, isFalse);
      await tester.pump(testDuration * 5);
      expect(c!.isAnimating, isTrue);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('loopDelay non-zero -> 0 during the pause resumes immediately', (WidgetTester tester) async {
      AnimationController? c;
      void grab(AnimationController x) => c = x;
      await tester.pumpWidget(spin(controller: grab, loopDelay: const Duration(seconds: 10)));
      await tester.pump(testDuration + const Duration(milliseconds: 5));
      expect(c!.isAnimating, isFalse, reason: 'in the loop pause');

      await tester.pumpWidget(spin(controller: grab));
      expect(c!.isAnimating, isTrue);
      await tester.pump(const Duration(seconds: 11));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('changing delay while the start is pending uses the new delay', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Duration delay) => wrap(
            FadeIn(
              delay: delay,
              duration: testDuration,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(const Duration(milliseconds: 200)));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpWidget(build(const Duration(milliseconds: 500)));
      await tester.pump(const Duration(milliseconds: 250));
      expect(c!.isAnimating, isFalse, reason: 'old 200ms delay was cancelled');
      await tester.pump(const Duration(milliseconds: 260));
      expect(c!.isAnimating, isTrue);
      await tester.pumpAndSettle();
    });

    testWidgets('changing delay after the start has no effect', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Duration delay) => wrap(
            FadeIn(
              delay: delay,
              duration: testDuration,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(Duration.zero));
      await tester.pump(testDuration ~/ 2);
      await tester.pumpWidget(build(const Duration(seconds: 1)));
      expect(c!.isAnimating, isTrue);
      await tester.pumpAndSettle();
      expect(c!.value, 1);
    });
  });

  group('TickerMode', () {
    testWidgets('a disabled TickerMode pauses the animation', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool enabled}) => wrap(
            TickerMode(
              enabled: enabled,
              child: FadeIn(
                duration: testDuration,
                controller: (AnimationController x) => c = x,
                child: testChild(),
              ),
            ),
          );

      await tester.pumpWidget(build(enabled: false));
      await tester.pump(testDuration * 3);
      expect(c!.value, 0);
      await tester.pumpWidget(build(enabled: true));
      await tester.pumpAndSettle();
      expect(c!.value, 1);
    });
  });
}
