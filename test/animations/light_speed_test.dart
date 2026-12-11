import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;
const double _deg = math.pi / 180;

void _identity(WidgetTester t) => expectVisual(t, opacity: 1, identity: true);

Matrix4 _translateSkew(double dx, double skewDeg) =>
    Matrix4.translationValues(dx, 0, 0)..multiply(Matrix4.skewX(skewDeg * _deg));

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'LightSpeedInLeft',
      type: LightSpeedInLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => LightSpeedInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => LightSpeedInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.lightSpeedInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.lightSpeedInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as LightSpeedInLeft).from},
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), _translateSkew(-1 * _from, 30));
      },
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'LightSpeedOutLeft',
      type: LightSpeedOutLeft,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => LightSpeedOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => LightSpeedOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.lightSpeedOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.lightSpeedOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as LightSpeedOutLeft).from},
      atStart: _identity,
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), _translateSkew(-1 * _from, -30));
      },
    ),
    AnimationSpec(
      name: 'LightSpeedInRight',
      type: LightSpeedInRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => LightSpeedInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => LightSpeedInRight(child: c),
      extension: (Widget c, AnimParams p) => c.lightSpeedInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.lightSpeedInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as LightSpeedInRight).from},
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), _translateSkew(1 * _from, -30));
      },
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'LightSpeedOutRight',
      type: LightSpeedOutRight,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => LightSpeedOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => LightSpeedOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.lightSpeedOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.lightSpeedOutRight(),
      props: (Widget w) => <String, Object?>{'from': (w as LightSpeedOutRight).from},
      atStart: _identity,
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), _translateSkew(1 * _from, 30));
      },
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('LightSpeed specifics', () {
    testWidgets('LightSpeedInRight arrives at 60% skewed the other way', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => LightSpeedInRight(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.6,
      );
      expectVisual(tester, opacity: 1);
      expectMatrixClose(combinedTransform(tester), _translateSkew(0, 20));
    });

    testWidgets('LightSpeedInLeft mirrors LightSpeedInRight at 80%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => LightSpeedInLeft(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.8,
      );
      expectMatrixClose(combinedTransform(tester), _translateSkew(0, 5));
    });

    testWidgets('default distance is 300', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => LightSpeedOutLeft(manualTrigger: true, controller: c, child: testChild()),
        1,
      );
      expectVisual(tester, dx: -300);
    });
  });
}
