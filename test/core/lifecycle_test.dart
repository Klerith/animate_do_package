import 'package:animate_do/animate_do.dart';
import 'package:animate_do/src/types/animate_do_base.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/harness.dart';

/// Every widget extending [AnimateDoBaseWidget], built with manualTrigger and
/// no controller, to check the shared constructor assertion.
final List<Widget Function()> _manualWithoutController = <Widget Function()>[
  () => FadeIn(manualTrigger: true, child: testChild()),
  () => FadeInDown(manualTrigger: true, child: testChild()),
  () => FadeOut(manualTrigger: true, child: testChild()),
  () => FadeOutUp(manualTrigger: true, child: testChild()),
  () => BackInDown(manualTrigger: true, child: testChild()),
  () => BackOutUp(manualTrigger: true, child: testChild()),
  () => BounceIn(manualTrigger: true, child: testChild()),
  () => ElasticIn(manualTrigger: true, child: testChild()),
  () => FlipInX(manualTrigger: true, child: testChild()),
  () => FlipX(manualTrigger: true, child: testChild()),
  () => SlideInLeft(manualTrigger: true, child: testChild()),
  () => ZoomIn(manualTrigger: true, child: testChild()),
  () => ZoomInDown(manualTrigger: true, child: testChild()),
  () => ZoomOut(manualTrigger: true, child: testChild()),
  () => Bounce(manualTrigger: true, child: testChild()),
  () => Spin(manualTrigger: true, child: testChild()),
  () => Wobble(manualTrigger: true, child: testChild()),
  () => JelloIn(manualTrigger: true, child: testChild()),
  () => MoveTo(manualTrigger: true, child: testChild()),
  () => MoveToArc(manualTrigger: true, child: testChild()),
];

void main() {
  group('AnimateDoBaseWidget invariants', () {
    test('manualTrigger=true without controller throws an assertion', () {
      for (final Widget Function() build in _manualWithoutController) {
        expect(build, throwsAssertionError);
      }
    });

    test('manualTrigger=true with controller is accepted', () {
      expect(
        () => FadeIn(manualTrigger: true, controller: (AnimationController c) {}, child: testChild()),
        returnsNormally,
      );
    });

    test('base defaults', () {
      final FadeIn w = FadeIn(child: testChild());
      expect(w.delay, Duration.zero);
      expect(w.curve, Curves.easeOut);
      expect(w.animate, isTrue);
      expect(w.infinite, isFalse);
      expect(w.manualTrigger, isFalse);
      expect(w.loopDelay, Duration.zero);
      expect(w.controller, isNull);
      expect(w.onFinish, isNull);
      expect(w.onLoop, isNull);
    });

    testWidgets('builds the child only once (cached via AnimatedBuilder.child)', (WidgetTester tester) async {
      int builds = 0;
      await tester.pumpWidget(
        wrap(
          FadeIn(
            duration: testDuration,
            child: Builder(
              builder: (BuildContext context) {
                builds++;
                return testChild();
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(builds, 1);
    });
  });

  group('controller callback', () {
    testWidgets('is invoked once during initState', (WidgetTester tester) async {
      int calls = 0;
      void callback(AnimationController c) => calls++;
      Widget build() => wrap(FadeIn(duration: testDuration, controller: callback, child: testChild()));

      await tester.pumpWidget(build());
      expect(calls, 1);
      await tester.pumpWidget(build());
      expect(calls, 1, reason: 'same callback is not re-invoked on rebuild');
      await tester.pumpAndSettle();
    });

    testWidgets('is re-invoked with the same controller when it changes', (WidgetTester tester) async {
      AnimationController? first;
      AnimationController? second;
      await tester.pumpWidget(
        wrap(FadeIn(duration: testDuration, controller: (AnimationController c) => first = c, child: testChild())),
      );
      await tester.pumpWidget(
        wrap(FadeIn(duration: testDuration, controller: (AnimationController c) => second = c, child: testChild())),
      );
      expect(first, isNotNull);
      expect(identical(first, second), isTrue);
      await tester.pumpAndSettle();
    });

    testWidgets('controller is disposed with the widget', (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(FadeIn(manualTrigger: true, controller: (AnimationController x) => c = x, child: testChild())),
      );
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      expect(() => c!.forward(), throwsA(isA<AssertionError>()));
    });
  });

  group('duration', () {
    testWidgets('changing duration mid-animation keeps running with the new duration', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Duration d) => wrap(
            FadeIn(duration: d, curve: Curves.linear, controller: (AnimationController x) => c = x, child: testChild()),
          );

      await tester.pumpWidget(build(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpWidget(build(const Duration(milliseconds: 1000)));
      expect(c!.duration, const Duration(milliseconds: 1000));
      await tester.pumpAndSettle();
      expect(c!.value, 1);
    });
  });

  group('delay handling', () {
    testWidgets('animate=false during the delay cancels the pending start', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            FadeIn(
              animate: animate,
              delay: const Duration(milliseconds: 200),
              duration: testDuration,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(build(animate: false));
      await tester.pump(const Duration(milliseconds: 500));
      expect(c!.value, 0);
      expect(c!.isAnimating, isFalse);
    });

    testWidgets('re-enabling animate restarts the delay', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            FadeIn(
              animate: animate,
              delay: const Duration(milliseconds: 200),
              duration: testDuration,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(animate: false));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpWidget(build(animate: true));
      await tester.pump(const Duration(milliseconds: 150));
      expect(c!.isAnimating, isFalse, reason: 'still waiting for the delay');
      await tester.pump(const Duration(milliseconds: 100));
      expect(c!.isAnimating, isTrue);
      await tester.pumpAndSettle();
      expect(c!.value, 1);
    });

    testWidgets('delay is applied again on every replay', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            FadeIn(
              animate: animate,
              delay: const Duration(milliseconds: 200),
              duration: testDuration,
              controller: (AnimationController x) => c = x,
              child: testChild(),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(const Duration(milliseconds: 210));
      await tester.pumpAndSettle();
      await tester.pumpWidget(build(animate: false));
      await tester.pumpAndSettle();
      expect(c!.value, 0);

      await tester.pumpWidget(build(animate: true));
      await tester.pump(const Duration(milliseconds: 100));
      expect(c!.value, 0);
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();
      expect(c!.value, 1);
    });
  });

  group('onFinish', () {
    testWidgets('reports forward and backward when driven manually', (WidgetTester tester) async {
      AnimationController? c;
      final List<AnimateDoDirection> received = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(
          FadeIn(
            manualTrigger: true,
            duration: testDuration,
            controller: (AnimationController x) => c = x,
            onFinish: received.add,
            child: testChild(),
          ),
        ),
      );
      c!.forward();
      await tester.pumpAndSettle();
      c!.reverse();
      await tester.pumpAndSettle();
      c!.forward();
      await tester.pumpAndSettle();
      expect(received, <AnimateDoDirection>[
        AnimateDoDirection.forward,
        AnimateDoDirection.backward,
        AnimateDoDirection.forward,
      ]);
    });

    testWidgets('is not called when the animation never runs', (WidgetTester tester) async {
      final List<AnimateDoDirection> received = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(FadeIn(animate: false, duration: testDuration, onFinish: received.add, child: testChild())),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(received, isEmpty);
    });

    testWidgets('infinite without loopDelay never reports completion', (WidgetTester tester) async {
      final List<AnimateDoDirection> received = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(Spin(infinite: true, duration: testDuration, onFinish: received.add, child: testChild())),
      );
      await tester.pump(testDuration * 5);
      expect(received, isEmpty);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });
  });

  group('infinite', () {
    testWidgets('manualTrigger prevents the loop from starting', (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          Spin(
            infinite: true,
            manualTrigger: true,
            duration: testDuration,
            controller: (AnimationController x) => c = x,
            child: testChild(),
          ),
        ),
      );
      await tester.pump(testDuration * 3);
      expect(c!.isAnimating, isFalse);
      expect(c!.value, 0);
    });

    testWidgets('loopDelay with initial delay: waits, plays, pauses, replays', (WidgetTester tester) async {
      AnimationController? c;
      int loops = 0;
      await tester.pumpWidget(
        wrap(
          Pulse(
            infinite: true,
            delay: const Duration(milliseconds: 100),
            loopDelay: const Duration(milliseconds: 100),
            duration: testDuration,
            controller: (AnimationController x) => c = x,
            onLoop: () => loops++,
            child: testChild(),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      expect(c!.isAnimating, isFalse);
      await tester.pump(const Duration(milliseconds: 60));
      expect(c!.isAnimating, isTrue);
      await tester.pump(testDuration + const Duration(milliseconds: 10));
      expect(loops, 1);
      expect(c!.isAnimating, isFalse);
      await tester.pump(const Duration(milliseconds: 110));
      expect(c!.isAnimating, isTrue);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('disposing during loopDelay pause is safe', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          Spin(
            infinite: true,
            loopDelay: const Duration(seconds: 1),
            duration: testDuration,
            child: testChild(),
          ),
        ),
      );
      await tester.pump(testDuration + const Duration(milliseconds: 10));
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('onLoop without loopDelay is never called', (WidgetTester tester) async {
      int loops = 0;
      await tester.pumpWidget(
        wrap(Spin(infinite: true, duration: testDuration, onLoop: () => loops++, child: testChild())),
      );
      await tester.pump(testDuration * 5);
      expect(loops, 0);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('toggling animate=true while already looping does not break the loop', (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Duration d) => wrap(
            Spin(infinite: true, duration: d, controller: (AnimationController x) => c = x, child: testChild()),
          );
      await tester.pumpWidget(build(testDuration));
      await tester.pump(testDuration * 1.5);
      await tester.pumpWidget(build(testDuration * 2));
      await tester.pump(testDuration * 3);
      expect(c!.isAnimating, isTrue);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });
  });

  group('ResetOnReverseAnimation', () {
    testWidgets('mid-animation toggle snaps to the start immediately', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            Swing(animate: animate, duration: testDuration, controller: (AnimationController x) => c = x, child: testChild()),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration ~/ 2);
      expect(c!.value, greaterThan(0));
      await tester.pumpWidget(build(animate: false));
      expect(c!.value, 0);
      expectVisual(tester, identity: true);
    });

    testWidgets('non-reset animations reverse from where they are', (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            FadeIn(animate: animate, duration: testDuration, curve: Curves.linear, controller: (AnimationController x) => c = x, child: testChild()),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration ~/ 2);
      final double mid = c!.value;
      await tester.pumpWidget(build(animate: false));
      expect(c!.status, AnimationStatus.reverse);
      await tester.pump(testDuration ~/ 4);
      expect(c!.value, lessThan(mid));
      expect(c!.value, greaterThan(0));
      await tester.pumpAndSettle();
      expect(c!.value, 0);
    });
  });
}
