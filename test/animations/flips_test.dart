import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _perspective = 200;

Matrix4 _withPerspective(double perspective) =>
    Matrix4.identity()..setEntry(3, 2, 1 / perspective);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'FlipInX',
      type: FlipInX,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FlipInX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FlipInX(child: c),
      extension: (Widget c, AnimParams p) => c.flipInX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.flipInX(),
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.rotationX(1.5));
      },
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FlipInY',
      type: FlipInY,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FlipInY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FlipInY(child: c),
      extension: (Widget c, AnimParams p) => c.flipInY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.flipInY(),
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.rotationY(1.5));
      },
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'FlipX',
      type: FlipX,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FlipX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, perspective: _perspective, child: c),
      buildDefault: (Widget c) => FlipX(child: c),
      extension: (Widget c, AnimParams p) => c.flipX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, perspective: _perspective),
      extensionDefault: (Widget c) => c.flipX(),
      props: (Widget w) => <String, Object?>{'perspective': (w as FlipX).perspective},
      atStart: (WidgetTester t) => expectMatrixClose(combinedTransform(t), _withPerspective(_perspective)),
      atEnd: (WidgetTester t) => expectMatrixClose(combinedTransform(t), _withPerspective(_perspective)),
    ),
    AnimationSpec(
      name: 'FlipY',
      type: FlipY,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => FlipY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, perspective: _perspective, child: c),
      buildDefault: (Widget c) => FlipY(child: c),
      extension: (Widget c, AnimParams p) => c.flipY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, perspective: _perspective),
      extensionDefault: (Widget c) => c.flipY(),
      props: (Widget w) => <String, Object?>{'perspective': (w as FlipY).perspective},
      atStart: (WidgetTester t) => expectMatrixClose(combinedTransform(t), _withPerspective(_perspective)),
      atEnd: (WidgetTester t) => expectMatrixClose(combinedTransform(t), _withPerspective(_perspective)),
    ),
    AnimationSpec(
      name: 'FlipOutX',
      type: FlipOutX,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => FlipOutX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FlipOutX(child: c),
      extension: (Widget c, AnimParams p) => c.flipOutX(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.flipOutX(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.rotationX(1.5));
      },
    ),
    AnimationSpec(
      name: 'FlipOutY',
      type: FlipOutY,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => FlipOutY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, child: c),
      buildDefault: (Widget c) => FlipOutY(child: c),
      extension: (Widget c, AnimParams p) => c.flipOutY(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish),
      extensionDefault: (Widget c) => c.flipOutY(),
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.rotationY(1.5));
      },
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('FlipInX / FlipInY specifics', () {
    testWidgets('FlipInX rotates around X and fades in by 65%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FlipInX(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.65,
      );
      expectVisual(tester, opacity: 1);
      expectMatrixClose(combinedTransform(tester), Matrix4.rotationX(1.5 * 0.35));
    });

    testWidgets('FlipInY rotates around Y', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FlipInY(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.5,
      );
      expectMatrixClose(combinedTransform(tester), Matrix4.rotationY(0.75));
    });

    testWidgets('rotation is centered on the child', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(FlipInX(child: testChild())));
      expect(tester.widget<Transform>(find.byType(Transform)).alignment, FractionalOffset.center);
      await tester.pumpAndSettle();
    });
  });

  group('FlipX / FlipY specifics', () {
    testWidgets('FlipX rotates around Y (half turn at 50%)', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FlipX(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.5,
      );
      final Matrix4 m = combinedTransform(tester);
      expect(m.entry(0, 0), closeTo(-1, tolerance));
      expect(m.entry(1, 1), closeTo(1, tolerance));
      expect(m.entry(2, 2), closeTo(-1, tolerance));
    });

    testWidgets('FlipY rotates around X (half turn at 50%)', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FlipY(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.5,
      );
      final Matrix4 m = combinedTransform(tester);
      expect(m.entry(0, 0), closeTo(1, tolerance));
      expect(m.entry(1, 1), closeTo(-1, tolerance));
      expect(m.entry(2, 2), closeTo(-1, tolerance));
    });

    testWidgets('quarter turn at 25%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => FlipX(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.25,
      );
      expect(combinedTransform(tester).entry(0, 0), closeTo(math.cos(math.pi / 2), tolerance));
    });

    testWidgets('default perspective is 400', (WidgetTester tester) async {
      for (final Widget w in <Widget>[FlipX(child: testChild()), FlipY(child: testChild())]) {
        await tester.pumpWidget(wrap(w));
        expect(combinedTransform(tester).entry(3, 2), closeTo(1 / 400, 1e-9));
        await tester.pumpAndSettle();
      }
      expect(FlipX(child: testChild()).perspective, 400);
      expect(FlipY(child: testChild()).perspective, 400);
    });

    testWidgets('custom perspective is applied', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(FlipY(perspective: 1000, child: testChild())));
      expect(combinedTransform(tester).entry(3, 2), closeTo(1 / 1000, 1e-9));
      await tester.pumpAndSettle();
    });

    test('perspective must be greater than 0', () {
      expect(() => FlipX(perspective: 0, child: testChild()), throwsAssertionError);
      expect(() => FlipY(perspective: -1, child: testChild()), throwsAssertionError);
    });
  });
}
