import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _deg = math.pi / 180;

void _identity(WidgetTester t) => expectVisual(t, opacity: 1, identity: true);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'RotateIn',
      type: RotateIn,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RotateIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateIn(child: c),
      extension: (Widget c, AnimParams p) => c.rotateIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateIn(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: -200 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RotateInDownLeft',
      type: RotateInDownLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RotateInDownLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateInDownLeft(child: c),
      extension: (Widget c, AnimParams p) => c.rotateInDownLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateInDownLeft(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: -45 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RotateInDownRight',
      type: RotateInDownRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RotateInDownRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateInDownRight(child: c),
      extension: (Widget c, AnimParams p) => c.rotateInDownRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateInDownRight(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: 45 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RotateInUpLeft',
      type: RotateInUpLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RotateInUpLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateInUpLeft(child: c),
      extension: (Widget c, AnimParams p) => c.rotateInUpLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateInUpLeft(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: 45 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RotateInUpRight',
      type: RotateInUpRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => RotateInUpRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateInUpRight(child: c),
      extension: (Widget c, AnimParams p) => c.rotateInUpRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateInUpRight(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: -90 * _deg),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'RotateOut',
      type: RotateOut,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RotateOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateOut(child: c),
      extension: (Widget c, AnimParams p) => c.rotateOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateOut(),
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: 200 * _deg),
    ),
    AnimationSpec(
      name: 'RotateOutDownLeft',
      type: RotateOutDownLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RotateOutDownLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateOutDownLeft(child: c),
      extension: (Widget c, AnimParams p) => c.rotateOutDownLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateOutDownLeft(),
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: 45 * _deg),
    ),
    AnimationSpec(
      name: 'RotateOutDownRight',
      type: RotateOutDownRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RotateOutDownRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateOutDownRight(child: c),
      extension: (Widget c, AnimParams p) => c.rotateOutDownRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateOutDownRight(),
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: -45 * _deg),
    ),
    AnimationSpec(
      name: 'RotateOutUpLeft',
      type: RotateOutUpLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RotateOutUpLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateOutUpLeft(child: c),
      extension: (Widget c, AnimParams p) => c.rotateOutUpLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateOutUpLeft(),
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: -45 * _deg),
    ),
    AnimationSpec(
      name: 'RotateOutUpRight',
      type: RotateOutUpRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => RotateOutUpRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => RotateOutUpRight(child: c),
      extension: (Widget c, AnimParams p) => c.rotateOutUpRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.rotateOutUpRight(),
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, rotation: 90 * _deg),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Rotates specifics', () {
    testWidgets('each rotation pivots on its Animate.css origin', (WidgetTester tester) async {
      final Map<Widget, Alignment> cases = <Widget, Alignment>{
        RotateIn(child: testChild()): Alignment.center,
        RotateInDownLeft(child: testChild()): Alignment.bottomLeft,
        RotateInDownRight(child: testChild()): Alignment.bottomRight,
        RotateInUpLeft(child: testChild()): Alignment.bottomLeft,
        RotateInUpRight(child: testChild()): Alignment.bottomRight,
        RotateOut(child: testChild()): Alignment.center,
        RotateOutDownLeft(child: testChild()): Alignment.bottomLeft,
        RotateOutDownRight(child: testChild()): Alignment.bottomRight,
        RotateOutUpLeft(child: testChild()): Alignment.bottomLeft,
        RotateOutUpRight(child: testChild()): Alignment.bottomRight,
      };
      for (final MapEntry<Widget, Alignment> e in cases.entries) {
        await tester.pumpWidget(wrap(e.key));
        final Transform transform = tester.widget<Transform>(find.byType(Transform));
        expect(transform.alignment, e.value, reason: e.key.runtimeType.toString());
        await tester.pumpWidget(wrap(const SizedBox.shrink()));
      }
    });
  });
}
