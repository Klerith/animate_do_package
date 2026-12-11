import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _deg = 0.0174533;

void _identity(WidgetTester t) => expectVisual(t, opacity: 1, identity: true);

Future<void> _pumpAt(
  WidgetTester tester,
  Widget Function(AnimateDoControllerCallback c) builder,
  double value,
) =>
    pumpAtValue(tester, builder, value);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'Bounce',
      type: Bounce,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.bounceOut,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => Bounce(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 30, child: c),
      buildDefault: (Widget c) => Bounce(child: c),
      extension: (Widget c, AnimParams p) => c.bounce(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 30),
      extensionDefault: (Widget c) => c.bounce(),
      props: (Widget w) => <String, Object?>{'from': (w as Bounce).from},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Dance',
      type: Dance,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Dance(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Dance(child: c),
      extension: (Widget c, AnimParams p) => c.dance(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.dance(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Flash',
      type: Flash,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.linearToEaseOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Flash(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Flash(child: c),
      extension: (Widget c, AnimParams p) => c.flash(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.flash(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1),
    ),
    AnimationSpec(
      name: 'HeartBeat',
      type: HeartBeat,
      defaultDuration: const Duration(milliseconds: 2500),
      defaultCurve: Curves.easeOutQuad,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => HeartBeat(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => HeartBeat(child: c),
      extension: (Widget c, AnimParams p) => c.heartBeat(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.heartBeat(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Jello',
      type: Jello,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeOut,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => Jello(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Jello(child: c),
      extension: (Widget c, AnimParams p) => c.jello(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.jello(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'JelloIn',
      type: JelloIn,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.bounceOut,
      build: (Widget c, AnimParams p) => JelloIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => JelloIn(child: c),
      extension: (Widget c, AnimParams p) => c.jelloIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.jelloIn(),
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.identity()..setEntry(0, 0, 2.5)..rotateX(1.5));
      },
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Pulse',
      type: Pulse,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Pulse(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 0.8, to: 1.2, child: c),
      buildDefault: (Widget c) => Pulse(child: c),
      extension: (Widget c, AnimParams p) => c.pulse(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 0.8, to: 1.2),
      extensionDefault: (Widget c) => c.pulse(),
      props: (Widget w) => <String, Object?>{'from': (w as Pulse).from, 'to': w.to},
      atStart: (WidgetTester t) => expectVisual(t, scale: 0.8),
      atEnd: (WidgetTester t) => expectVisual(t, scale: 0.8),
    ),
    AnimationSpec(
      name: 'Roulette',
      type: Roulette,
      defaultDuration: const Duration(milliseconds: 3500),
      defaultCurve: Curves.elasticOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Roulette(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25, child: c),
      buildDefault: (Widget c) => Roulette(child: c),
      extension: (Widget c, AnimParams p) => c.roulette(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25),
      extensionDefault: (Widget c) => c.roulette(),
      props: (Widget w) => <String, Object?>{'spins': (w as Roulette).spins},
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, rotation: 1.25 * 2 * math.pi),
    ),
    AnimationSpec(
      name: 'RubberBand',
      type: RubberBand,
      defaultDuration: const Duration(milliseconds: 2000),
      defaultCurve: Curves.easeOut,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => RubberBand(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => RubberBand(child: c),
      extension: (Widget c, AnimParams p) => c.rubberBand(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.rubberBand(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'ShakeX',
      type: ShakeX,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => ShakeX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 10, child: c),
      buildDefault: (Widget c) => ShakeX(child: c),
      extension: (Widget c, AnimParams p) => c.shakeX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 10),
      extensionDefault: (Widget c) => c.shakeX(),
      props: (Widget w) => <String, Object?>{'from': (w as ShakeX).from},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'ShakeY',
      type: ShakeY,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => ShakeY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 10, child: c),
      buildDefault: (Widget c) => ShakeY(child: c),
      extension: (Widget c, AnimParams p) => c.shakeY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, from: 10),
      extensionDefault: (Widget c) => c.shakeY(),
      props: (Widget w) => <String, Object?>{'from': (w as ShakeY).from},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Spin',
      type: Spin,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Spin(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25, child: c),
      buildDefault: (Widget c) => Spin(child: c),
      extension: (Widget c, AnimParams p) => c.spin(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25),
      extensionDefault: (Widget c) => c.spin(),
      props: (Widget w) => <String, Object?>{'spins': (w as Spin).spins},
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, rotation: math.pi / 2),
    ),
    AnimationSpec(
      name: 'SpinPerfect',
      type: SpinPerfect,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => SpinPerfect(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25, child: c),
      buildDefault: (Widget c) => SpinPerfect(child: c),
      extension: (Widget c, AnimParams p) => c.spinPerfect(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, spins: 1.25),
      extensionDefault: (Widget c) => c.spinPerfect(),
      props: (Widget w) => <String, Object?>{'spins': (w as SpinPerfect).spins},
      atStart: _identity,
      atEnd: (WidgetTester t) => expectVisual(t, rotation: math.pi / 2),
    ),
    AnimationSpec(
      name: 'Swing',
      type: Swing,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeOut,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => Swing(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Swing(child: c),
      extension: (Widget c, AnimParams p) => c.swing(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.swing(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Tada',
      type: Tada,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Tada(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Tada(child: c),
      extension: (Widget c, AnimParams p) => c.tada(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.tada(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Wobble',
      type: Wobble,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      supportsLoop: true,
      resetsOnReverse: true,
      build: (Widget c, AnimParams p) => Wobble(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => Wobble(child: c),
      extension: (Widget c, AnimParams p) => c.wobble(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, infinite: p.infinite, manualTrigger: p.manualTrigger, loopDelay: p.loopDelay, controller: p.controller, onFinish: p.onFinish, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.wobble(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'HeadShake',
      type: HeadShake,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => HeadShake(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, child: c),
      buildDefault: (Widget c) => HeadShake(child: c),
      extension: (Widget c, AnimParams p) => c.headShake(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop),
      extensionDefault: (Widget c) => c.headShake(),
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Floating',
      type: Floating,
      defaultDuration: const Duration(milliseconds: 2000),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Floating(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, from: 6, child: c),
      buildDefault: (Widget c) => Floating(child: c),
      extension: (Widget c, AnimParams p) => c.floating(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, from: 6),
      extensionDefault: (Widget c) => c.floating(),
      props: (Widget w) => <String, Object?>{'from': (w as Floating).from},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Breathe',
      type: Breathe,
      defaultDuration: const Duration(milliseconds: 2000),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Breathe(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, to: 1.2, child: c),
      buildDefault: (Widget c) => Breathe(child: c),
      extension: (Widget c, AnimParams p) => c.breathe(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, to: 1.2),
      extensionDefault: (Widget c) => c.breathe(),
      props: (Widget w) => <String, Object?>{'to': (w as Breathe).to},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Wave',
      type: Wave,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Wave(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, angle: 0.3, child: c),
      buildDefault: (Widget c) => Wave(child: c),
      extension: (Widget c, AnimParams p) => c.wave(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, angle: 0.3),
      extensionDefault: (Widget c) => c.wave(),
      props: (Widget w) => <String, Object?>{'angle': (w as Wave).angle},
      atStart: _identity,
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'Glitch',
      type: Glitch,
      defaultDuration: const Duration(milliseconds: 400),
      defaultCurve: Curves.linear,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Glitch(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, from: 4, child: c),
      buildDefault: (Widget c) => Glitch(child: c),
      extension: (Widget c, AnimParams p) => c.glitch(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, from: 4),
      extensionDefault: (Widget c) => c.glitch(),
      props: (Widget w) => <String, Object?>{'from': (w as Glitch).from},
      atStart: _identity,
      atEnd: _identity,
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Bounce keyframes', () {
    testWidgets('reaches the peak (-from) at 35%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Bounce(manualTrigger: true, controller: c, from: 30, child: testChild()), 0.35);
      expectVisual(tester, dx: 0, dy: -30);
    });

    testWidgets('default from is 50', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Bounce(manualTrigger: true, controller: c, child: testChild()), 0.35);
      expectVisual(tester, dy: -50);
    });

    testWidgets('is above its resting place mid-way', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Bounce(manualTrigger: true, controller: c, child: testChild()), 0.2);
      expect(combinedTransform(tester).entry(1, 3), lessThan(0));
    });
  });

  group('Dance keyframes', () {
    testWidgets('skews -0.2 at 1/3 and +0.2 at 2/3', (WidgetTester tester) async {
      Widget build(AnimateDoControllerCallback c) => Dance(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild());
      await _pumpAt(tester, build, 1 / 3);
      expect(combinedTransform(tester).entry(1, 0), closeTo(math.tan(-0.2), tolerance));
      await _pumpAt(tester, build, 2 / 3);
      expect(combinedTransform(tester).entry(1, 0), closeTo(math.tan(0.2), tolerance));
    });
  });

  group('Flash keyframes', () {
    final Map<double, double> opacityAt = <double, double>{0.25: 0, 0.5: 1, 0.75: 0, 0.125: 0.5};
    for (final MapEntry<double, double> e in opacityAt.entries) {
      testWidgets('opacity is ${e.value} at ${e.key}', (WidgetTester tester) async {
        await _pumpAt(tester, (AnimateDoControllerCallback c) => Flash(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), e.key);
        expectVisual(tester, opacity: e.value);
      });
    }
  });

  group('HeartBeat keyframes', () {
    final Map<double, double> scaleAt = <double, double>{0.14: 1.3, 0.28: 1.0, 0.42: 1.3, 0.70: 1.0, 0.85: 1.0, 0.07: 1.15};
    for (final MapEntry<double, double> e in scaleAt.entries) {
      testWidgets('scale is ${e.value} at ${e.key}', (WidgetTester tester) async {
        await _pumpAt(tester, (AnimateDoControllerCallback c) => HeartBeat(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), e.key);
        expectVisual(tester, scale: e.value);
      });
    }
  });

  group('Jello keyframes', () {
    testWidgets('skews -12.5deg on both axes at 22.2%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Jello(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.222);
      final Matrix4 m = combinedTransform(tester);
      expect(m.entry(0, 1), closeTo(math.tan(-12.5 * _deg), tolerance));
      expect(m.entry(1, 0), closeTo(math.tan(-12.5 * _deg), tolerance));
    });

    testWidgets('no skew during the first 11.1%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Jello(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.1);
      expectVisual(tester, identity: true);
    });
  });

  group('JelloIn keyframes', () {
    testWidgets('fully visible at 65%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => JelloIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.65);
      expectVisual(tester, opacity: 1);
    });

    testWidgets('horizontal stretch shrinks from 2.5 to 1', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => JelloIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.5);
      expect(combinedTransform(tester).entry(0, 0), closeTo(1.75, tolerance));
    });

    test('does not expose infinite (one-shot entrance)', () {
      expect(JelloIn(child: testChild()).infinite, isFalse);
    });
  });

  group('Pulse keyframes', () {
    testWidgets('reaches `to` at 50%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Pulse(manualTrigger: true, controller: c, curve: Curves.linear, from: 0.8, to: 1.2, child: testChild()), 0.5);
      expectVisual(tester, scale: 1.2);
    });

    testWidgets('defaults: from 1, to 1.5', (WidgetTester tester) async {
      final Pulse pulse = Pulse(child: testChild());
      expect(pulse.from, 1);
      expect(pulse.to, 1.5);
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Pulse(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.5);
      expectVisual(tester, scale: 1.5);
    });
  });

  group('Roulette', () {
    testWidgets('angle is spins * 2pi at the end', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Roulette(manualTrigger: true, controller: c, curve: Curves.linear, spins: 0.25, child: testChild()), 1);
      expectVisual(tester, rotation: math.pi / 2);
    });

    testWidgets('default spins is 2 (ends upright)', (WidgetTester tester) async {
      expect(Roulette(child: testChild()).spins, 2);
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Roulette(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.125);
      expectVisual(tester, rotation: math.pi / 2);
    });
  });

  group('RubberBand keyframes', () {
    final Map<double, List<double>> scaleAt = <double, List<double>>{
      0.3: <double>[1.25, 0.75],
      0.4: <double>[0.75, 1.25],
      0.5: <double>[1.15, 0.85],
      0.65: <double>[0.95, 1.05],
      0.75: <double>[1.05, 0.95],
    };
    for (final MapEntry<double, List<double>> e in scaleAt.entries) {
      testWidgets('scale is ${e.value} at ${e.key}', (WidgetTester tester) async {
        await _pumpAt(tester, (AnimateDoControllerCallback c) => RubberBand(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), e.key);
        expectVisual(tester, scaleX: e.value[0], scaleY: e.value[1]);
      });
    }
  });

  group('Shake', () {
    testWidgets('ShakeX oscillates horizontally by from', (WidgetTester tester) async {
      Widget build(AnimateDoControllerCallback c) => ShakeX(manualTrigger: true, controller: c, curve: Curves.linear, from: 10, child: testChild());
      await _pumpAt(tester, build, 0.125);
      expectVisual(tester, dx: 10, dy: 0);
      await _pumpAt(tester, build, 0.375);
      expectVisual(tester, dx: -10, dy: 0);
      await _pumpAt(tester, build, 0.25);
      expectVisual(tester, dx: 0, dy: 0);
    });

    testWidgets('ShakeY oscillates vertically by from', (WidgetTester tester) async {
      Widget build(AnimateDoControllerCallback c) => ShakeY(manualTrigger: true, controller: c, curve: Curves.linear, from: 10, child: testChild());
      await _pumpAt(tester, build, 0.125);
      expectVisual(tester, dx: 0, dy: 10);
      await _pumpAt(tester, build, 0.375);
      expectVisual(tester, dx: 0, dy: -10);
    });

    test('default amplitude is 20', () {
      expect(ShakeX(child: testChild()).from, 20);
      expect(ShakeY(child: testChild()).from, 20);
    });
  });

  group('Spin / SpinPerfect', () {
    testWidgets('rotates a quarter turn at 25% with one spin', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Spin(manualTrigger: true, controller: c, child: testChild()), 0.25);
      expectVisual(tester, rotation: math.pi / 2);
    });

    testWidgets('multiple spins multiply the angle', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Spin(manualTrigger: true, controller: c, spins: 3, child: testChild()), 0.5);
      expectVisual(tester, rotation: 3 * math.pi);
    });

    test('spins must be greater than 0', () {
      expect(() => Spin(spins: 0, child: testChild()), throwsAssertionError);
      expect(() => Spin(spins: -1, child: testChild()), throwsAssertionError);
    });

    testWidgets('SpinPerfect delegates every parameter to Spin', (WidgetTester tester) async {
      void onLoop() {}
      void onFinish(AnimateDoDirection d) {}
      await tester.pumpWidget(
        wrap(
          SpinPerfect(
            duration: const Duration(milliseconds: 321),
            delay: const Duration(milliseconds: 10),
            curve: Curves.easeIn,
            infinite: true,
            loopDelay: const Duration(milliseconds: 20),
            onLoop: onLoop,
            onFinish: onFinish,
            spins: 4,
            child: testChild(),
          ),
        ),
      );
      final Spin spin = tester.widget(find.byType(Spin));
      expect(spin.duration, const Duration(milliseconds: 321));
      expect(spin.delay, const Duration(milliseconds: 10));
      expect(spin.curve, Curves.easeIn);
      expect(spin.infinite, isTrue);
      expect(spin.loopDelay, const Duration(milliseconds: 20));
      expect(spin.onLoop, same(onLoop));
      expect(spin.onFinish, same(onFinish));
      expect(spin.spins, 4);
      await tester.pumpWidget(wrap(const SizedBox.shrink()));
    });
  });

  group('Swing keyframes', () {
    final Map<double, double> rotationAt = <double, double>{0.2: 0.261799, 0.4: -0.174533, 0.6: 0.087266, 0.8: -0.087266};
    for (final MapEntry<double, double> e in rotationAt.entries) {
      testWidgets('rotation is ${e.value} at ${e.key}', (WidgetTester tester) async {
        await _pumpAt(tester, (AnimateDoControllerCallback c) => Swing(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), e.key);
        expectVisual(tester, rotation: e.value);
      });
    }

    testWidgets('pivots on the top center', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(Swing(child: testChild())));
      expect(tester.widget<Transform>(find.byType(Transform)).alignment, Alignment.topCenter);
      await tester.pumpAndSettle();
    });
  });

  group('Tada keyframes', () {
    testWidgets('shrinks to 0.9 and tilts left at 10%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Tada(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.1);
      expectMatrixClose(
        combinedTransform(tester),
        Matrix4.diagonal3Values(0.9, 0.9, 1)..rotateZ(-0.0523599),
      );
    });

    testWidgets('grows to 1.1 at 30%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Tada(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.3);
      final Matrix4 m = combinedTransform(tester);
      expect(m.getMaxScaleOnAxis(), closeTo(1.1, tolerance));
    });
  });

  group('Wobble keyframes', () {
    testWidgets('translation is relative to the screen width', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Wobble(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.15);
      final double width = MediaQuery.sizeOf(tester.element(find.byKey(childKey))).width;
      expectMatrixClose(
        combinedTransform(tester),
        Matrix4.translationValues(-0.15 * width, 0, 0)..rotateZ(-0.0872665),
      );
    });

    testWidgets('reacts to a different screen width', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Wobble(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()), 0.15);
      expect(combinedTransform(tester).entry(0, 3), closeTo(-60, tolerance));
    });
  });

  group('HeadShake keyframes', () {
    testWidgets('moves left and turns -9deg at 6.5%', (WidgetTester tester) async {
      await _pumpAt(
        tester,
        (AnimateDoControllerCallback c) => HeadShake(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.065,
      );
      expectMatrixClose(
        combinedTransform(tester),
        Matrix4.translationValues(-6, 0, 0)..rotateY(-9 * _deg),
      );
    });

    testWidgets('rests during the second half', (WidgetTester tester) async {
      await _pumpAt(
        tester,
        (AnimateDoControllerCallback c) => HeadShake(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.75,
      );
      _identity(tester);
    });
  });

  group('Loopable ambient animations', () {
    testWidgets('Floating rises by from at 50%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Floating(manualTrigger: true, controller: c, child: testChild()), 0.5);
      expectVisual(tester, dx: 0, dy: -8);
    });

    testWidgets('Breathe peaks at to at 50%', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Breathe(manualTrigger: true, controller: c, child: testChild()), 0.5);
      expectVisual(tester, scale: 1.05);
    });

    testWidgets('Wave reaches its angle at 25% pivoting on the bottom center', (WidgetTester tester) async {
      await _pumpAt(tester, (AnimateDoControllerCallback c) => Wave(manualTrigger: true, controller: c, child: testChild()), 0.25);
      expectVisual(tester, rotation: 10 * _deg);
      expect(tester.widget<Transform>(find.byType(Transform)).alignment, Alignment.bottomCenter);
    });

    testWidgets('Glitch follows its fixed keyframes', (WidgetTester tester) async {
      final Map<double, Offset> keyframes = <double, Offset>{
        0.2: const Offset(-3, 3),
        0.4: const Offset(-3, -3),
        0.6: const Offset(3, 3),
        0.8: const Offset(3, -3),
      };
      for (final MapEntry<double, Offset> e in keyframes.entries) {
        await _pumpAt(tester, (AnimateDoControllerCallback c) => Glitch(manualTrigger: true, controller: c, child: testChild()), e.key);
        expectVisual(tester, dx: e.value.dx, dy: e.value.dy);
      }
    });

    testWidgets('they keep looping with infinite: true', (WidgetTester tester) async {
      for (final Widget w in <Widget>[
        Floating(infinite: true, duration: testDuration, child: testChild()),
        Breathe(infinite: true, duration: testDuration, child: testChild()),
        Wave(infinite: true, duration: testDuration, child: testChild()),
        Glitch(infinite: true, duration: testDuration, child: testChild()),
      ]) {
        await tester.pumpWidget(wrap(w));
        await tester.pump(testDuration * 3.5);
        expect(controllerOf(tester).isAnimating, isTrue, reason: w.runtimeType.toString());
        await tester.pumpWidget(wrap(const SizedBox.shrink()));
      }
    });
  });
}
