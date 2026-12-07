// ignore_for_file: avoid_dynamic_calls

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'FadeOut',
      type: FadeOut,
      defaultDuration: const Duration(milliseconds: 300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FadeOut(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.fadeOut(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0),
    ),
    AnimationSpec(
      name: 'FadeOutDown',
      type: FadeOutDown,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutDown(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutDown(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
    ),
    AnimationSpec(
      name: 'FadeOutDownBig',
      type: FadeOutDownBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutDownBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutDownBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutDownBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutDownBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutDownBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
    ),
    AnimationSpec(
      name: 'FadeOutUp',
      type: FadeOutUp,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutUp(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutUp(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
    ),
    AnimationSpec(
      name: 'FadeOutUpBig',
      type: FadeOutUpBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutUpBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutUpBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutUpBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutUpBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutUpBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
    ),
    AnimationSpec(
      name: 'FadeOutLeft',
      type: FadeOutLeft,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
    ),
    AnimationSpec(
      name: 'FadeOutLeftBig',
      type: FadeOutLeftBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutLeftBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutLeftBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutLeftBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutLeftBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutLeftBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
    ),
    AnimationSpec(
      name: 'FadeOutRight',
      type: FadeOutRight,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutRight(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
    ),
    AnimationSpec(
      name: 'FadeOutRightBig',
      type: FadeOutRightBig,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeOutRightBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeOutRightBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeOutRightBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeOutRightBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeOutRightBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Fade out specifics', () {
    testWidgets('FadeOut opacity decreases linearly', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeOut(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.25,
      );
      expectVisual(tester, opacity: 0.75);
    });

    testWidgets('directional opacity reaches 0 at 65% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeOutDown(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.65,
      );
      expectVisual(tester, opacity: 0, dy: 65);
    });

    testWidgets('default from is 100 for regular variants and 600 for Big', (WidgetTester tester) async {
      final Map<Widget Function(AnimateDoControllerCallback), double> cases = <Widget Function(AnimateDoControllerCallback), double>{
        (AnimateDoControllerCallback c) => FadeOutDown(manualTrigger: true, controller: c, child: testChild()): 100,
        (AnimateDoControllerCallback c) => FadeOutUp(manualTrigger: true, controller: c, child: testChild()): 100,
        (AnimateDoControllerCallback c) => FadeOutLeft(manualTrigger: true, controller: c, child: testChild()): 100,
        (AnimateDoControllerCallback c) => FadeOutRight(manualTrigger: true, controller: c, child: testChild()): 100,
        (AnimateDoControllerCallback c) => FadeOutDownBig(manualTrigger: true, controller: c, child: testChild()): 600,
        (AnimateDoControllerCallback c) => FadeOutUpBig(manualTrigger: true, controller: c, child: testChild()): 600,
        (AnimateDoControllerCallback c) => FadeOutLeftBig(manualTrigger: true, controller: c, child: testChild()): 600,
        (AnimateDoControllerCallback c) => FadeOutRightBig(manualTrigger: true, controller: c, child: testChild()): 600,
      };
      for (final MapEntry<Widget Function(AnimateDoControllerCallback), double> entry in cases.entries) {
        await pumpAtValue(tester, entry.key, 1);
        final Matrix4 m = combinedTransform(tester);
        expect(m.entry(0, 3).abs() + m.entry(1, 3).abs(), entry.value);
      }
    });

    testWidgets('Big variants delegate to their regular counterpart', (WidgetTester tester) async {
      final Map<Widget, Type> cases = <Widget, Type>{
        FadeOutDownBig(child: testChild()): FadeOutDown,
        FadeOutUpBig(child: testChild()): FadeOutUp,
        FadeOutLeftBig(child: testChild()): FadeOutLeft,
        FadeOutRightBig(child: testChild()): FadeOutRight,
      };
      for (final MapEntry<Widget, Type> entry in cases.entries) {
        await tester.pumpWidget(wrap(entry.key));
        expect(find.byType(entry.value), findsOneWidget);
        expect(controllerOf(tester).duration, (entry.key as dynamic).duration);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('child stays in the tree after fading out', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(FadeOut(duration: testDuration, child: testChild())));
      await tester.pumpAndSettle();
      expect(find.byKey(childKey), findsOneWidget);
      expectVisual(tester, opacity: 0);
    });
  });
}
