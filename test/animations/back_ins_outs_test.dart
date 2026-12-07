import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _d = 50;
const Duration _duration = Duration(milliseconds: 1200);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    // ---------------------------------------------------------------- Back In
    AnimationSpec(
      name: 'BackInDown',
      type: BackInDown,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d, child: c),
      buildDefault: (Widget c) => BackInDown(child: c),
      extension: (Widget c, AnimParams p) => c.backInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d),
      extensionDefault: (Widget c) => c.backInDown(),
      props: (Widget w) => <String, Object?>{'from': (w as BackInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: 0, dy: -_d),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BackInUp',
      type: BackInUp,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d, child: c),
      buildDefault: (Widget c) => BackInUp(child: c),
      extension: (Widget c, AnimParams p) => c.backInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d),
      extensionDefault: (Widget c) => c.backInUp(),
      props: (Widget w) => <String, Object?>{'from': (w as BackInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: 0, dy: _d),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BackInLeft',
      type: BackInLeft,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d, child: c),
      buildDefault: (Widget c) => BackInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.backInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d),
      extensionDefault: (Widget c) => c.backInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as BackInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: -_d, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BackInRight',
      type: BackInRight,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d, child: c),
      buildDefault: (Widget c) => BackInRight(child: c),
      extension: (Widget c, AnimParams p) => c.backInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d),
      extensionDefault: (Widget c) => c.backInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as BackInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: _d, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    // --------------------------------------------------------------- Back Out
    AnimationSpec(
      name: 'BackOutDown',
      type: BackOutDown,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d, child: c),
      buildDefault: (Widget c) => BackOutDown(child: c),
      extension: (Widget c, AnimParams p) => c.backOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d),
      extensionDefault: (Widget c) => c.backOutDown(),
      props: (Widget w) => <String, Object?>{'to': (w as BackOutDown).to},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: 0, dy: _d),
    ),
    AnimationSpec(
      name: 'BackOutUp',
      type: BackOutUp,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d, child: c),
      buildDefault: (Widget c) => BackOutUp(child: c),
      extension: (Widget c, AnimParams p) => c.backOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d),
      extensionDefault: (Widget c) => c.backOutUp(),
      props: (Widget w) => <String, Object?>{'to': (w as BackOutUp).to},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: 0, dy: -_d),
    ),
    AnimationSpec(
      name: 'BackOutLeft',
      type: BackOutLeft,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d, child: c),
      buildDefault: (Widget c) => BackOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.backOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _d),
      extensionDefault: (Widget c) => c.backOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as BackOutLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: -_d, dy: 0),
    ),
    AnimationSpec(
      name: 'BackOutRight',
      type: BackOutRight,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BackOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d, child: c),
      buildDefault: (Widget c) => BackOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.backOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, to: _d),
      extensionDefault: (Widget c) => c.backOutRight(),
      props: (Widget w) => <String, Object?>{'to': (w as BackOutRight).to},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.7, dx: _d, dy: 0),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Back In keyframes', () {
    testWidgets('at 20%: opacity 0.7, still shrunk', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackInDown(manualTrigger: true, controller: c, curve: Curves.linear, from: 80, child: testChild()),
        0.2,
      );
      expectVisual(tester, opacity: 0.7, scale: 0.7, dy: -60);
    });

    testWidgets('at 80%: in place, still shrunk', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackInLeft(manualTrigger: true, controller: c, curve: Curves.linear, from: 80, child: testChild()),
        0.8,
      );
      expectVisual(tester, opacity: 0.7, scale: 0.7, dx: 0, dy: 0);
    });

    testWidgets('at 90%: growing back to full size', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackInRight(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.9,
      );
      expectVisual(tester, opacity: 0.85, scale: 0.85, dx: 0);
    });

    testWidgets('default from is 1000 in every direction', (WidgetTester tester) async {
      final Map<Widget Function(AnimateDoControllerCallback), Offset> cases = <Widget Function(AnimateDoControllerCallback), Offset>{
        (AnimateDoControllerCallback c) => BackInDown(manualTrigger: true, controller: c, child: testChild()): const Offset(0, -1000),
        (AnimateDoControllerCallback c) => BackInUp(manualTrigger: true, controller: c, child: testChild()): const Offset(0, 1000),
        (AnimateDoControllerCallback c) => BackInLeft(manualTrigger: true, controller: c, child: testChild()): const Offset(-1000, 0),
        (AnimateDoControllerCallback c) => BackInRight(manualTrigger: true, controller: c, child: testChild()): const Offset(1000, 0),
      };
      for (final MapEntry<Widget Function(AnimateDoControllerCallback), Offset> e in cases.entries) {
        await pumpAtValue(tester, e.key, 0);
        expectVisual(tester, dx: e.value.dx, dy: e.value.dy);
      }
    });
  });

  group('Back Out keyframes', () {
    testWidgets('at 20%: shrunk, still in place', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackOutDown(manualTrigger: true, controller: c, curve: Curves.linear, to: 80, child: testChild()),
        0.2,
      );
      expectVisual(tester, opacity: 0.7, scale: 0.7, dx: 0, dy: 0);
    });

    testWidgets('at 60%: half way out', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackOutUp(manualTrigger: true, controller: c, curve: Curves.linear, to: 80, child: testChild()),
        0.6,
      );
      expectVisual(tester, opacity: 0.7, scale: 0.7, dy: -40);
    });

    testWidgets('at 90%: fading out', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BackOutRight(manualTrigger: true, controller: c, curve: Curves.linear, to: 80, child: testChild()),
        0.9,
      );
      expectVisual(tester, opacity: 0.35, scale: 0.7, dx: 70);
    });

    testWidgets('default distance is 1000 in every direction', (WidgetTester tester) async {
      final Map<Widget Function(AnimateDoControllerCallback), Offset> cases = <Widget Function(AnimateDoControllerCallback), Offset>{
        (AnimateDoControllerCallback c) => BackOutDown(manualTrigger: true, controller: c, child: testChild()): const Offset(0, 1000),
        (AnimateDoControllerCallback c) => BackOutUp(manualTrigger: true, controller: c, child: testChild()): const Offset(0, -1000),
        (AnimateDoControllerCallback c) => BackOutLeft(manualTrigger: true, controller: c, child: testChild()): const Offset(-1000, 0),
        (AnimateDoControllerCallback c) => BackOutRight(manualTrigger: true, controller: c, child: testChild()): const Offset(1000, 0),
      };
      for (final MapEntry<Widget Function(AnimateDoControllerCallback), Offset> e in cases.entries) {
        await pumpAtValue(tester, e.key, 1);
        expectVisual(tester, dx: e.value.dx, dy: e.value.dy);
      }
    });
  });
}
