// ignore_for_file: avoid_dynamic_calls

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    // ---------------------------------------------------------------- Bounces
    AnimationSpec(
      name: 'BounceIn',
      type: BounceIn,
      defaultDuration: const Duration(milliseconds: 750),
      defaultCurve: Curves.easeOutCubic,
      build: (Widget c, AnimParams p) => BounceIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => BounceIn(child: c),
      extension: (Widget c, AnimParams p) => c.bounceIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.bounceIn(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.3),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BounceInDown',
      type: BounceInDown,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceOut,
      build: (Widget c, AnimParams p) => BounceInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceInDown(child: c),
      extension: (Widget c, AnimParams p) => c.bounceInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceInDown(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BounceInUp',
      type: BounceInUp,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceOut,
      build: (Widget c, AnimParams p) => BounceInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceInUp(child: c),
      extension: (Widget c, AnimParams p) => c.bounceInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceInUp(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BounceInLeft',
      type: BounceInLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceOut,
      build: (Widget c, AnimParams p) => BounceInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.bounceInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BounceInRight',
      type: BounceInRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceOut,
      build: (Widget c, AnimParams p) => BounceInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceInRight(child: c),
      extension: (Widget c, AnimParams p) => c.bounceInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    // --------------------------------------------------------------- Elastics
    AnimationSpec(
      name: 'ElasticIn',
      type: ElasticIn,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.elasticOut,
      build: (Widget c, AnimParams p) => ElasticIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => ElasticIn(child: c),
      extension: (Widget c, AnimParams p) => c.elasticIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.elasticIn(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ElasticInDown',
      type: ElasticInDown,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.elasticOut,
      build: (Widget c, AnimParams p) => ElasticInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => ElasticInDown(child: c),
      extension: (Widget c, AnimParams p) => c.elasticInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.elasticInDown(),
      props: (Widget w) => <String, Object?>{'from': (w as ElasticInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ElasticInUp',
      type: ElasticInUp,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.elasticOut,
      build: (Widget c, AnimParams p) => ElasticInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => ElasticInUp(child: c),
      extension: (Widget c, AnimParams p) => c.elasticInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.elasticInUp(),
      props: (Widget w) => <String, Object?>{'from': (w as ElasticInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ElasticInLeft',
      type: ElasticInLeft,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.elasticOut,
      build: (Widget c, AnimParams p) => ElasticInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => ElasticInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.elasticInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.elasticInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as ElasticInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ElasticInRight',
      type: ElasticInRight,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.elasticOut,
      build: (Widget c, AnimParams p) => ElasticInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => ElasticInRight(child: c),
      extension: (Widget c, AnimParams p) => c.elasticInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.elasticInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as ElasticInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'BounceOut',
      type: BounceOut,
      defaultDuration: const Duration(milliseconds: 750),
      defaultCurve: Curves.easeInCubic,
      build: (Widget c, AnimParams p) => BounceOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => BounceOut(child: c),
      extension: (Widget c, AnimParams p) => c.bounceOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.bounceOut(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.3),
    ),
    AnimationSpec(
      name: 'BounceOutUp',
      type: BounceOutUp,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceIn,
      build: (Widget c, AnimParams p) => BounceOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceOutUp(child: c),
      extension: (Widget c, AnimParams p) => c.bounceOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceOutUp(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceOutUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: -_from),
    ),
    AnimationSpec(
      name: 'BounceOutDown',
      type: BounceOutDown,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceIn,
      build: (Widget c, AnimParams p) => BounceOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceOutDown(child: c),
      extension: (Widget c, AnimParams p) => c.bounceOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceOutDown(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceOutDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: 0, dy: _from),
    ),
    AnimationSpec(
      name: 'BounceOutLeft',
      type: BounceOutLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceIn,
      build: (Widget c, AnimParams p) => BounceOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.bounceOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceOutLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: -_from, dy: 0),
    ),
    AnimationSpec(
      name: 'BounceOutRight',
      type: BounceOutRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.bounceIn,
      build: (Widget c, AnimParams p) => BounceOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => BounceOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.bounceOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.bounceOutRight(),
      props: (Widget w) => <String, Object?>{'from': (w as BounceOutRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, dx: _from, dy: 0),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('BounceIn keyframes', () {
    final Map<double, double> scaleAt = <double, double>{0.2: 1.1, 0.4: 0.9, 0.6: 1.03, 0.8: 0.97};
    for (final MapEntry<double, double> e in scaleAt.entries) {
      testWidgets('scale is ${e.value} at ${e.key}', (WidgetTester tester) async {
        await pumpAtValue(
          tester,
          (AnimateDoControllerCallback c) => BounceIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
          e.key,
        );
        expectVisual(tester, scale: e.value);
      });
    }

    testWidgets('opacity reaches 1 at 60%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BounceIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.3,
      );
      expectVisual(tester, opacity: 0.5);
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BounceIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.6,
      );
      expectVisual(tester, opacity: 1);
    });
  });

  group('Directional bounces / elastics delegate to FadeIn*', () {
    testWidgets('wrapper builds the matching FadeIn widget with its params', (WidgetTester tester) async {
      final Map<Widget, Type> cases = <Widget, Type>{
        BounceInDown(child: testChild()): FadeInDown,
        BounceInUp(child: testChild()): FadeInUp,
        BounceInLeft(child: testChild()): FadeInLeft,
        BounceInRight(child: testChild()): FadeInRight,
        ElasticInDown(child: testChild()): FadeInDown,
        ElasticInUp(child: testChild()): FadeInUp,
        ElasticInLeft(child: testChild()): FadeInLeft,
        ElasticInRight(child: testChild()): FadeInRight,
        BounceOutDown(child: testChild()): FadeOutDown,
        BounceOutUp(child: testChild()): FadeOutUp,
        BounceOutLeft(child: testChild()): FadeOutLeft,
        BounceOutRight(child: testChild()): FadeOutRight,
      };
      for (final MapEntry<Widget, Type> e in cases.entries) {
        await tester.pumpWidget(wrap(e.key));
        final dynamic outer = e.key;
        final dynamic inner = tester.widget(find.byType(e.value));
        expect(inner.duration, outer.duration);
        expect(inner.curve, outer.curve);
        expect(inner.from, outer.from);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('bounce variants default from is 75, elastic variants 200', (WidgetTester tester) async {
      final Map<Widget Function(AnimateDoControllerCallback), double> cases = <Widget Function(AnimateDoControllerCallback), double>{
        (AnimateDoControllerCallback c) => BounceInDown(manualTrigger: true, controller: c, child: testChild()): 75,
        (AnimateDoControllerCallback c) => BounceInUp(manualTrigger: true, controller: c, child: testChild()): 75,
        (AnimateDoControllerCallback c) => BounceInLeft(manualTrigger: true, controller: c, child: testChild()): 75,
        (AnimateDoControllerCallback c) => BounceInRight(manualTrigger: true, controller: c, child: testChild()): 75,
        (AnimateDoControllerCallback c) => ElasticInDown(manualTrigger: true, controller: c, child: testChild()): 200,
        (AnimateDoControllerCallback c) => ElasticInUp(manualTrigger: true, controller: c, child: testChild()): 200,
        (AnimateDoControllerCallback c) => ElasticInLeft(manualTrigger: true, controller: c, child: testChild()): 200,
        (AnimateDoControllerCallback c) => ElasticInRight(manualTrigger: true, controller: c, child: testChild()): 200,
      };
      for (final MapEntry<Widget Function(AnimateDoControllerCallback), double> e in cases.entries) {
        await pumpAtValue(tester, e.key, 0);
        final Matrix4 m = combinedTransform(tester);
        expect(m.entry(0, 3).abs() + m.entry(1, 3).abs(), e.value);
      }
    });
  });

  group('ElasticIn specifics', () {
    testWidgets('opacity is fully visible after 45% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ElasticIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.45,
      );
      expectVisual(tester, opacity: 1, scale: 0.45);
    });

    testWidgets('default elasticOut curve overshoots scale 1', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ElasticIn(manualTrigger: true, controller: c, child: testChild()),
        0.2,
      );
      expect(combinedTransform(tester).entry(0, 0), greaterThan(1));
    });
  });

  group('BounceOut specifics', () {
    testWidgets('squeezes, pops above 1 and stays visible until 55%', (WidgetTester tester) async {
      final AnimationController controller = await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BounceOut(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.2,
      );
      expectVisual(tester, opacity: 1, scale: 0.9);
      controller.value = 0.5;
      await tester.pump();
      expectVisual(tester, opacity: 1, scale: 1.11);
      controller.value = 0.55;
      await tester.pump();
      expectVisual(tester, opacity: 1, scale: 1.11);
    });
  });
}
