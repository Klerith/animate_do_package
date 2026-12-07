import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'MoveTo',
      type: MoveTo,
      defaultDuration: const Duration(milliseconds: 300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => MoveTo(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, top: 10, bottom: 50, left: 5, right: 25, child: c),
      buildDefault: (Widget c) => MoveTo(child: c),
      extension: (Widget c, AnimParams p) => c.moveTo(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, top: 10, bottom: 50, left: 5, right: 25),
      extensionDefault: (Widget c) => c.moveTo(),
      props: (Widget w) {
        final MoveTo m = w as MoveTo;
        return <String, Object?>{'top': m.top, 'bottom': m.bottom, 'left': m.left, 'right': m.right};
      },
      atStart: (WidgetTester t) => expectVisual(t, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, dx: 20, dy: 40),
    ),
    AnimationSpec(
      name: 'MoveToArc',
      type: MoveToArc,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => MoveToArc(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, top: 10, bottom: 50, left: 5, right: 25, upward: true, child: c),
      buildDefault: (Widget c) => MoveToArc(child: c),
      extension: (Widget c, AnimParams p) => c.moveToArc(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, top: 10, bottom: 50, left: 5, right: 25, upward: true),
      extensionDefault: (Widget c) => c.moveToArc(),
      props: (Widget w) {
        final MoveToArc m = w as MoveToArc;
        return <String, Object?>{'top': m.top, 'bottom': m.bottom, 'left': m.left, 'right': m.right, 'upward': m.upward};
      },
      atStart: (WidgetTester t) => expectVisual(t, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, dx: 20, dy: -40),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  Future<void> pumpMoveTo(
    WidgetTester tester,
    double value, {
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
  }) =>
      pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => MoveTo(manualTrigger: true, controller: c, curve: Curves.linear, top: top, bottom: bottom, left: left, right: right, child: testChild()),
        value,
      );

  Future<void> pumpArc(
    WidgetTester tester,
    double value, {
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
    bool upward = false,
  }) =>
      pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => MoveToArc(manualTrigger: true, controller: c, curve: Curves.linear, top: top, bottom: bottom, left: left, right: right, upward: upward, child: testChild()),
        value,
      );

  group('MoveTo geometry', () {
    test('defaults are zero on every side', () {
      final MoveTo m = MoveTo(child: testChild());
      expect(<double>[m.top, m.bottom, m.left, m.right], <double>[0, 0, 0, 0]);
    });

    testWidgets('no offsets means no movement', (WidgetTester tester) async {
      await pumpMoveTo(tester, 1);
      expectVisual(tester, identity: true);
    });

    final Map<String, List<double>> cases = <String, List<double>>{
      // name: [top, bottom, left, right, expectedDx, expectedDy]
      'top moves up': <double>[30, 0, 0, 0, 0, -30],
      'bottom moves down': <double>[0, 30, 0, 0, 0, 30],
      'left moves left': <double>[0, 0, 30, 0, -30, 0],
      'right moves right': <double>[0, 0, 0, 30, 30, 0],
      'right - left composes horizontally': <double>[0, 0, 30, 100, 70, 0],
      'bottom - top composes vertically': <double>[20, 50, 0, 0, 0, 30],
      'negative left behaves as right': <double>[0, 0, -50, 0, 50, 0],
      'negative top behaves as bottom': <double>[-15, 0, 0, 0, 0, 15],
      'diagonal movement': <double>[0, 40, 0, 60, 60, 40],
    };
    for (final MapEntry<String, List<double>> e in cases.entries) {
      testWidgets(e.key, (WidgetTester tester) async {
        final List<double> v = e.value;
        await pumpMoveTo(tester, 1, top: v[0], bottom: v[1], left: v[2], right: v[3]);
        expectVisual(tester, dx: v[4], dy: v[5]);
      });
    }

    testWidgets('moves linearly along the straight line', (WidgetTester tester) async {
      await pumpMoveTo(tester, 0.5, bottom: 40, right: 60);
      expectVisual(tester, dx: 30, dy: 20);
    });

    testWidgets('applies the curve on both axes', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => MoveTo(manualTrigger: true, controller: c, curve: Curves.easeIn, bottom: 100, right: 100, child: testChild()),
        0.5,
      );
      final double expected = 100 * Curves.easeIn.transform(0.5);
      expectVisual(tester, dx: expected, dy: expected);
    });
  });

  group('MoveToArc geometry', () {
    test('defaults are zero on every side and upward=false', () {
      final MoveToArc m = MoveToArc(child: testChild());
      expect(<double>[m.top, m.bottom, m.left, m.right], <double>[0, 0, 0, 0]);
      expect(m.upward, isFalse);
    });

    testWidgets('no offsets means no movement', (WidgetTester tester) async {
      await pumpArc(tester, 1);
      expectVisual(tester, identity: true);
    });

    testWidgets('downward arc follows (1 - cos) on Y and linear X', (WidgetTester tester) async {
      for (final double t in <double>[0, 0.25, 0.5, 0.75, 1]) {
        await pumpArc(tester, t, bottom: 100, right: 80);
        final double angle = t * math.pi / 2;
        expectVisual(tester, dx: 80 * t, dy: 100 * (1 - math.cos(angle)));
      }
    });

    testWidgets('negative vertical radius arcs upward with the cos path', (WidgetTester tester) async {
      await pumpArc(tester, 0.5, top: 100);
      expectVisual(tester, dx: 0, dy: -100 * (1 - math.cos(math.pi / 4)));
      await pumpArc(tester, 1, top: 100);
      expectVisual(tester, dy: -100);
    });

    testWidgets('upward=true follows the sine path and always goes up', (WidgetTester tester) async {
      for (final double t in <double>[0.25, 0.5, 1]) {
        await pumpArc(tester, t, bottom: 100, upward: true);
        expectVisual(tester, dy: -100 * math.sin(t * math.pi / 2));
      }
      // The sign of the radius is ignored when upward is true.
      await pumpArc(tester, 1, top: 100, upward: true);
      expectVisual(tester, dy: -100);
    });

    testWidgets('sine path rises faster than the cos path early on', (WidgetTester tester) async {
      await pumpArc(tester, 0.25, bottom: 100, upward: true);
      final double sinY = combinedTransform(tester).entry(1, 3).abs();
      await pumpArc(tester, 0.25, top: 100);
      final double cosY = combinedTransform(tester).entry(1, 3).abs();
      expect(sinY, greaterThan(cosY));
    });

    testWidgets('negative left moves right', (WidgetTester tester) async {
      await pumpArc(tester, 1, left: -40);
      expectVisual(tester, dx: 40, dy: 0);
    });
  });
}
