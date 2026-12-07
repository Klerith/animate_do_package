import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'FadeIn',
      type: FadeIn,
      defaultDuration: const Duration(milliseconds: 300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FadeIn(child: c),
      extension: (Widget c, AnimParams p) => c.fadeIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.fadeIn(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1),
    ),
    AnimationSpec(
      name: 'FadeInDown',
      type: FadeInDown,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInDown(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInDown(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInDownBig',
      type: FadeInDownBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInDownBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInDownBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInDownBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInDownBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInDownBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInUp',
      type: FadeInUp,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInUp(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInUp(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInUpBig',
      type: FadeInUpBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInUpBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInUpBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInUpBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInUpBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInUpBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInLeft',
      type: FadeInLeft,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInLeftBig',
      type: FadeInLeftBig,
      defaultDuration: const Duration(milliseconds: 1300),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInLeftBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInLeftBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInLeftBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInLeftBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInLeftBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInRight',
      type: FadeInRight,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInRight(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FadeInRightBig',
      type: FadeInRightBig,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FadeInRightBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => FadeInRightBig(child: c),
      extension: (Widget c, AnimParams p) => c.fadeInRightBig(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.fadeInRightBig(),
      props: (Widget w) => <String, Object?>{'from': (w as FadeInRightBig).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('FadeIn specifics', () {
    testWidgets('opacity follows the curve linearly', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.25,
      );
      expectVisual(tester, opacity: 0.25);
    });

    testWidgets('applies the provided curve', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeIn(manualTrigger: true, controller: c, curve: Curves.easeIn, child: testChild()),
        0.5,
      );
      expectVisual(tester, opacity: Curves.easeIn.transform(0.5));
    });
  });

  group('Directional fade ins', () {
    testWidgets('opacity reaches 1 at 65% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeInDown(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.65,
      );
      expectVisual(tester, opacity: 1, dy: -35);
    });

    testWidgets('default from is 100 for regular variants', (WidgetTester tester) async {
      for (final Widget Function(AnimateDoControllerCallback) builder in <Widget Function(AnimateDoControllerCallback)>[
        (AnimateDoControllerCallback c) => FadeInDown(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInUp(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInLeft(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInRight(manualTrigger: true, controller: c, child: testChild()),
      ]) {
        await pumpAtValue(tester, builder, 0);
        final Matrix4 m = combinedTransform(tester);
        expect(m.entry(0, 3).abs() + m.entry(1, 3).abs(), 100);
      }
    });

    testWidgets('default from is 600 for Big variants', (WidgetTester tester) async {
      for (final Widget Function(AnimateDoControllerCallback) builder in <Widget Function(AnimateDoControllerCallback)>[
        (AnimateDoControllerCallback c) => FadeInDownBig(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInUpBig(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInLeftBig(manualTrigger: true, controller: c, child: testChild()),
        (AnimateDoControllerCallback c) => FadeInRightBig(manualTrigger: true, controller: c, child: testChild()),
      ]) {
        await pumpAtValue(tester, builder, 0);
        final Matrix4 m = combinedTransform(tester);
        expect(m.entry(0, 3).abs() + m.entry(1, 3).abs(), 600);
      }
    });

    testWidgets('Big variants delegate to their regular counterpart', (WidgetTester tester) async {
      final Map<Widget, Type> cases = <Widget, Type>{
        FadeInDownBig(child: testChild()): FadeInDown,
        FadeInUpBig(child: testChild()): FadeInUp,
        FadeInLeftBig(child: testChild()): FadeInLeft,
        FadeInRightBig(child: testChild()): FadeInRight,
      };
      for (final MapEntry<Widget, Type> entry in cases.entries) {
        await tester.pumpWidget(wrap(entry.key));
        expect(find.byType(entry.value), findsOneWidget);
        final AnimationController c = controllerOf(tester);
        expect(c.duration, (entry.key as dynamic).duration);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('translation is interpolated with the curve', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FadeInRight(manualTrigger: true, controller: c, curve: Curves.linear, from: 80, child: testChild()),
        0.5,
      );
      expectVisual(tester, dx: 40, dy: 0);
    });
  });
}
