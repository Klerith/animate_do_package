// Shared behavior tests executed for every animation widget.
//
// Widgets that are stateless wrappers expose the same fields as the base
// widgets but share no common interface, so the fields are read
// dynamically.
// ignore_for_file: avoid_dynamic_calls

import 'package:animate_do/animate_do.dart';
import 'package:animate_do/src/types/animate_do_reset_marker.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

void _expectSameCommonFields(Widget actual, Widget expected, AnimationSpec spec) {
  final dynamic a = actual;
  final dynamic e = expected;
  expect(actual.runtimeType, expected.runtimeType, reason: 'type');
  expect(actual.key, expected.key, reason: 'key');
  expect(a.duration, e.duration, reason: 'duration');
  expect(a.delay, e.delay, reason: 'delay');
  expect(a.curve, e.curve, reason: 'curve');
  expect(a.animate, e.animate, reason: 'animate');
  expect(a.manualTrigger, e.manualTrigger, reason: 'manualTrigger');
  expect(a.controller, e.controller, reason: 'controller');
  expect(a.onFinish, e.onFinish, reason: 'onFinish');
  if (spec.supportsLoop) {
    expect(a.infinite, e.infinite, reason: 'infinite');
    expect(a.loopDelay, e.loopDelay, reason: 'loopDelay');
    expect(a.onLoop, e.onLoop, reason: 'onLoop');
  }
  expect(spec.props(actual), spec.props(expected), reason: 'specific props');
}

/// Registers the full behavior suite for [spec].
void runCommonAnimationTests(AnimationSpec spec) {
  group('${spec.name} common behavior', () {
    testWidgets('renders its child with the default constructor',
        (WidgetTester tester) async {
      await tester.pumpWidget(wrap(spec.buildDefault(testChild())));
      expect(find.byKey(childKey), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.byKey(childKey), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'default constructor uses ${spec.defaultDuration.inMilliseconds}ms '
        'and its default curve', (WidgetTester tester) async {
      final Widget widget = spec.buildDefault(testChild());
      expect(widget.runtimeType, spec.type);
      final dynamic dyn = widget;
      expect(dyn.duration, spec.defaultDuration);
      expect(dyn.delay, Duration.zero);
      expect(dyn.curve, spec.defaultCurve);
      expect(dyn.animate, isTrue);
      expect(dyn.manualTrigger, isFalse);

      await tester.pumpWidget(wrap(widget));
      expect(controllerOf(tester).duration, spec.defaultDuration);
      await tester.pumpAndSettle();
    });

    testWidgets('state mixes ResetOnReverseAnimation: ${spec.resetsOnReverse}',
        (WidgetTester tester) async {
      await tester.pumpWidget(wrap(spec.buildDefault(testChild())));
      expect(animateDoState(tester) is ResetOnReverseAnimation,
          spec.resetsOnReverse,);
      await tester.pumpAndSettle();
    });

    test('sugar syntax with defaults equals the default constructor', () {
      _expectSameCommonFields(
        spec.extensionDefault(testChild()),
        spec.buildDefault(testChild()),
        spec,
      );
    });

    test('sugar syntax forwards every parameter', () {
      void controller(AnimationController c) {}
      void onFinish(AnimateDoDirection d) {}
      void onLoop() {}
      final Widget child = testChild();
      final AnimParams p = AnimParams(
        key: const ValueKey<String>('sugar'),
        duration: const Duration(milliseconds: 123),
        delay: const Duration(milliseconds: 45),
        curve: Curves.easeInCubic,
        animate: false,
        manualTrigger: true,
        infinite: true,
        loopDelay: const Duration(milliseconds: 67),
        controller: controller,
        onFinish: onFinish,
        onLoop: onLoop,
      );
      final Widget sugar = spec.extension(child, p);
      final Widget cls = spec.build(child, p);
      _expectSameCommonFields(sugar, cls, spec);

      final dynamic dyn = sugar;
      expect(dyn.child, same(child));
      expect(sugar.key, p.key);
      expect(dyn.duration, p.duration);
      expect(dyn.delay, p.delay);
      if (spec.hasCurve) expect(dyn.curve, p.curve);
      expect(dyn.animate, p.animate);
      expect(dyn.manualTrigger, p.manualTrigger);
      expect(dyn.controller, same(controller));
      expect(dyn.onFinish, same(onFinish));
      if (spec.supportsLoop) {
        expect(dyn.infinite, isTrue);
        expect(dyn.loopDelay, p.loopDelay);
        expect(dyn.onLoop, same(onLoop));
      }
    });

    testWidgets('forwards the key to the outer widget',
        (WidgetTester tester) async {
      const Key key = ValueKey<String>('outer');
      await tester.pumpWidget(
        wrap(spec.build(testChild(), const AnimParams(key: key))),
      );
      expect(find.byKey(key), findsOneWidget);
      expect(tester.widget(find.byKey(key)).runtimeType, spec.type);
      await tester.pumpAndSettle();
    });

    testWidgets('controller value 0 / 1 render the start / end states',
        (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              manualTrigger: true,
              controller: (AnimationController x) => c = x,
            ),
          ),
        ),
      );
      expect(c!.value, 0);
      spec.atStart(tester);

      c!.value = 1;
      await tester.pump();
      spec.atEnd(tester);

      c!.value = 0;
      await tester.pump();
      spec.atStart(tester);
    });

    testWidgets('plays automatically, settles at the end state and fires '
        'onFinish(forward) once', (WidgetTester tester) async {
      AnimationController? c;
      final List<AnimateDoDirection> finishes = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              controller: (AnimationController x) => c = x,
              onFinish: finishes.add,
            ),
          ),
        ),
      );
      expect(c!.isAnimating, isTrue);
      spec.atStart(tester);

      await tester.pump(testDuration ~/ 2);
      expect(c!.value, closeTo(0.5, 0.05));
      expect(finishes, isEmpty);

      await tester.pumpAndSettle();
      expect(c!.status, AnimationStatus.completed);
      expect(c!.value, 1);
      spec.atEnd(tester);
      expect(finishes, <AnimateDoDirection>[AnimateDoDirection.forward]);
    });

    testWidgets('does not start when animate is false',
        (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              animate: false,
              controller: (AnimationController x) => c = x,
            ),
          ),
        ),
      );
      await tester.pump(testDuration * 3);
      expect(c!.isAnimating, isFalse);
      expect(c!.value, 0);
      spec.atStart(tester);
    });

    testWidgets('waits for delay before starting', (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              delay: const Duration(milliseconds: 200),
              controller: (AnimationController x) => c = x,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 150));
      expect(c!.isAnimating, isFalse);
      expect(c!.value, 0);
      spec.atStart(tester);

      await tester.pump(const Duration(milliseconds: 60));
      expect(c!.isAnimating, isTrue);

      await tester.pumpAndSettle();
      expect(c!.value, 1);
      spec.atEnd(tester);
    });

    testWidgets('manualTrigger exposes a controller that drives the animation',
        (WidgetTester tester) async {
      AnimationController? c;
      final List<AnimateDoDirection> finishes = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              manualTrigger: true,
              controller: (AnimationController x) => c = x,
              onFinish: finishes.add,
            ),
          ),
        ),
      );
      expect(c, isNotNull);
      expect(c!.duration, testDuration);

      await tester.pump(testDuration * 3);
      expect(c!.value, 0);
      expect(c!.isAnimating, isFalse);

      c!.forward();
      await tester.pumpAndSettle();
      spec.atEnd(tester);

      c!.reverse();
      await tester.pumpAndSettle();
      spec.atStart(tester);
      expect(finishes, <AnimateDoDirection>[
        AnimateDoDirection.forward,
        AnimateDoDirection.backward,
      ]);
    });

    testWidgets('manualTrigger ignores animate toggles',
        (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                manualTrigger: true,
                controller: (AnimationController x) => c = x,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: false));
      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration * 2);
      expect(c!.value, 0);
      expect(c!.isAnimating, isFalse);
    });

    testWidgets(
        spec.resetsOnReverse
            ? 'animate=false snaps back to the start state'
            : 'animate=false plays the animation backward',
        (WidgetTester tester) async {
      AnimationController? c;
      final List<AnimateDoDirection> finishes = <AnimateDoDirection>[];
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                controller: (AnimationController x) => c = x,
                onFinish: finishes.add,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pumpAndSettle();
      spec.atEnd(tester);

      await tester.pumpWidget(build(animate: false));
      if (spec.resetsOnReverse) {
        expect(c!.value, 0);
        expect(c!.isAnimating, isFalse);
      } else {
        expect(c!.status, AnimationStatus.reverse);
        await tester.pump(testDuration ~/ 2);
        expect(c!.value, closeTo(0.5, 0.05));
      }
      await tester.pumpAndSettle();
      expect(c!.value, 0);
      spec.atStart(tester);
      expect(finishes.first, AnimateDoDirection.forward);
      expect(finishes.last, AnimateDoDirection.backward);
    });

    testWidgets('animate false -> true starts the animation',
        (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                controller: (AnimationController x) => c = x,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: false));
      await tester.pump(testDuration);
      expect(c!.value, 0);

      await tester.pumpWidget(build(animate: true));
      expect(c!.isAnimating, isTrue);
      await tester.pumpAndSettle();
      expect(c!.value, 1);
      spec.atEnd(tester);
    });

    testWidgets('can be replayed: true -> false -> true',
        (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                controller: (AnimationController x) => c = x,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pumpAndSettle();
      await tester.pumpWidget(build(animate: false));
      await tester.pumpAndSettle();
      expect(c!.value, 0);
      await tester.pumpWidget(build(animate: true));
      await tester.pumpAndSettle();
      expect(c!.value, 1);
      spec.atEnd(tester);
    });

    testWidgets('updates the controller duration on rebuild',
        (WidgetTester tester) async {
      AnimationController? c;
      Widget build(Duration duration) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                duration: duration,
                manualTrigger: true,
                controller: (AnimationController x) => c = x,
              ),
            ),
          );

      await tester.pumpWidget(build(testDuration));
      expect(c!.duration, testDuration);
      await tester.pumpWidget(build(const Duration(milliseconds: 750)));
      expect(c!.duration, const Duration(milliseconds: 750));
    });

    testWidgets('disposing mid-animation is safe', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(spec.build(testChild(), const AnimParams())));
      await tester.pump(testDuration ~/ 2);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      await tester.pump(testDuration * 2);
      expect(tester.takeException(), isNull);
    });

    testWidgets('disposing during the delay is safe',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            const AnimParams(delay: Duration(seconds: 1)),
          ),
        ),
      );
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
    });

    if (spec.supportsLoop) _runLoopTests(spec);
  });
}

/// Small margin so a frame lands right after the animation completes.
const Duration _epsilon = Duration(milliseconds: 5);

void _runLoopTests(AnimationSpec spec) {
  group('infinite', () {
    testWidgets('repeats indefinitely', (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              infinite: true,
              controller: (AnimationController x) => c = x,
            ),
          ),
        ),
      );
      await tester.pump(testDuration * 2.5);
      expect(c!.isAnimating, isTrue);
      expect(c!.value, closeTo(0.5, 0.05));
      await tester.pump(testDuration * 10);
      expect(c!.isAnimating, isTrue);

      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      expect(tester.takeException(), isNull);
    });

    testWidgets('respects the initial delay', (WidgetTester tester) async {
      AnimationController? c;
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              infinite: true,
              delay: const Duration(milliseconds: 200),
              controller: (AnimationController x) => c = x,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 150));
      expect(c!.isAnimating, isFalse);
      await tester.pump(const Duration(milliseconds: 60));
      expect(c!.isAnimating, isTrue);
      await tester.pump(testDuration * 5);
      expect(c!.isAnimating, isTrue);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('loopDelay pauses between iterations and fires onLoop',
        (WidgetTester tester) async {
      AnimationController? c;
      int loops = 0;
      final List<AnimateDoDirection> finishes = <AnimateDoDirection>[];
      await tester.pumpWidget(
        wrap(
          spec.build(
            testChild(),
            AnimParams(
              infinite: true,
              loopDelay: const Duration(milliseconds: 50),
              controller: (AnimationController x) => c = x,
              onFinish: finishes.add,
              onLoop: () => loops++,
            ),
          ),
        ),
      );
      expect(loops, 0);

      await tester.pump(testDuration + _epsilon);
      expect(c!.status, AnimationStatus.completed);
      expect(loops, 1);
      expect(finishes, <AnimateDoDirection>[AnimateDoDirection.forward]);

      await tester.pump(const Duration(milliseconds: 30));
      expect(c!.isAnimating, isFalse, reason: 'still in the loop pause');

      await tester.pump(const Duration(milliseconds: 30));
      expect(c!.isAnimating, isTrue, reason: 'next iteration started');

      await tester.pump(testDuration + _epsilon);
      expect(loops, 2);

      await tester.pumpWidget(wrap(const SizedBox.shrink()));
      await tester.pump(const Duration(milliseconds: 200));
      expect(loops, 2, reason: 'no loop after dispose');
      expect(tester.takeException(), isNull);
    });

    testWidgets('animate=false stops the loop and resets to the start',
        (WidgetTester tester) async {
      AnimationController? c;
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                infinite: true,
                controller: (AnimationController x) => c = x,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration * 1.5);
      expect(c!.isAnimating, isTrue);

      await tester.pumpWidget(build(animate: false));
      expect(c!.isAnimating, isFalse);
      expect(c!.value, 0);
      await tester.pump(testDuration * 3);
      expect(c!.isAnimating, isFalse);
      spec.atStart(tester);

      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration * 2.5);
      expect(c!.isAnimating, isTrue, reason: 'loop restarts');
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });

    testWidgets('animate=false during loopDelay pause cancels next iteration',
        (WidgetTester tester) async {
      AnimationController? c;
      int loops = 0;
      Widget build({required bool animate}) => wrap(
            spec.build(
              testChild(),
              AnimParams(
                animate: animate,
                infinite: true,
                loopDelay: const Duration(milliseconds: 100),
                controller: (AnimationController x) => c = x,
                onLoop: () => loops++,
              ),
            ),
          );

      await tester.pumpWidget(build(animate: true));
      await tester.pump(testDuration + _epsilon);
      expect(loops, 1);
      await tester.pumpWidget(build(animate: false));
      await tester.pump(const Duration(milliseconds: 300));
      expect(c!.isAnimating, isFalse);
      expect(c!.value, 0);
      expect(loops, 1);
    });
  });
}
