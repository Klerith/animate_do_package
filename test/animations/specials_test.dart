import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;
const double _deg = math.pi / 180;

void _identity(WidgetTester t) => expectVisual(t, opacity: 1, identity: true);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'RollIn',
      type: RollIn,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RollIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => RollIn(child: c),
      extension: (Widget c, AnimParams p) => c.rollIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.rollIn(),
      props: (Widget w) => <String, Object?>{'from': (w as RollIn).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0, rotation: -120 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RollOut',
      type: RollOut,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RollOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => RollOut(child: c),
      extension: (Widget c, AnimParams p) => c.rollOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.rollOut(),
      props: (Widget w) => <String, Object?>{'from': (w as RollOut).from},
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0, rotation: 120 * _deg),
    ),
    AnimationSpec(
      name: 'Hinge',
      type: Hinge,
      defaultDuration: const Duration(milliseconds: 2000),
      defaultCurve: Curves.easeInOut,
      build: (Widget c, AnimParams p) => Hinge(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => Hinge(child: c),
      extension: (Widget c, AnimParams p) => c.hinge(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.hinge(),
      props: (Widget w) => <String, Object?>{'from': (w as Hinge).from},
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from, rotation: 0),
    ),
    AnimationSpec(
      name: 'JackInTheBox',
      type: JackInTheBox,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => JackInTheBox(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => JackInTheBox(child: c),
      extension: (Widget c, AnimParams p) => c.jackInTheBox(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.jackInTheBox(),
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.rotationZ(30 * _deg)..multiply(Matrix4.diagonal3Values(0.1, 0.1, 1)));
      },
      atEnd: _identity,
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Hinge specifics', () {
    testWidgets('swings to 80deg from the top left corner, then to 60deg', (WidgetTester tester) async {
      final AnimationController controller = await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => Hinge(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.2,
      );
      expectVisual(tester, opacity: 1, dy: 0, rotation: 80 * _deg);
      final Transform rotate = tester.widgetList<Transform>(find.byType(Transform)).last;
      expect(rotate.alignment, Alignment.topLeft);
      controller.value = 0.4;
      await tester.pump();
      expectVisual(tester, opacity: 1, dy: 0, rotation: 60 * _deg);
    });

    testWidgets('falls 700px by default', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => Hinge(manualTrigger: true, controller: c, child: testChild()),
        1,
      );
      expectVisual(tester, dy: 700);
    });
  });

  group('JackInTheBox specifics', () {
    testWidgets('pivots on the bottom center and tilts -10deg at 50%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => JackInTheBox(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.5,
      );
      final Transform transform = tester.widget<Transform>(find.byType(Transform));
      expect(transform.alignment, Alignment.bottomCenter);
      expectMatrixClose(
        combinedTransform(tester),
        Matrix4.rotationZ(-10 * _deg)..multiply(Matrix4.diagonal3Values(0.55, 0.55, 1)),
      );
    });
  });

  group('Roll specifics', () {
    testWidgets('RollIn default distance is 300', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => RollIn(manualTrigger: true, controller: c, child: testChild()),
        0,
      );
      expectVisual(tester, dx: -300);
    });
  });
}
