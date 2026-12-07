import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'ZoomIn',
      type: ZoomIn,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeInOutCubicEmphasized,
      build: (Widget c, AnimParams p) => ZoomIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5, child: c),
      buildDefault: (Widget c) => ZoomIn(child: c),
      extension: (Widget c, AnimParams p) => c.zoomIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5),
      extensionDefault: (Widget c) => c.zoomIn(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomIn).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, scale: 1.5),
    ),
    AnimationSpec(
      name: 'ZoomInDown',
      type: ZoomInDown,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomInDown(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -300, child: c),
      buildDefault: (Widget c) => ZoomInDown(child: c),
      extension: (Widget c, AnimParams p) => c.zoomInDown(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -300),
      extensionDefault: (Widget c) => c.zoomInDown(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 0, dy: -300),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ZoomOut',
      type: ZoomOut,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeInOutCubicEmphasized,
      build: (Widget c, AnimParams p) => ZoomOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 0.25, child: c),
      buildDefault: (Widget c) => ZoomOut(child: c),
      extension: (Widget c, AnimParams p) => c.zoomOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 0.25),
      extensionDefault: (Widget c) => c.zoomOut(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomOut).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.25),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('ZoomIn specifics', () {
    testWidgets('default from=1 ends at natural size', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(ZoomIn(duration: testDuration, child: testChild())));
      await tester.pumpAndSettle();
      expectVisual(tester, opacity: 1, identity: true);
    });

    testWidgets('opacity is fully visible after 25% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ZoomIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.25,
      );
      expectVisual(tester, opacity: 1, scale: 0.25);
    });
  });

  group('ZoomOut specifics', () {
    testWidgets('default from=0 shrinks to nothing', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(ZoomOut(duration: testDuration, child: testChild())));
      await tester.pumpAndSettle();
      expectVisual(tester, opacity: 0, scale: 0);
    });

    testWidgets('opacity reaches 0 at 85% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ZoomOut(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.85,
      );
      expectVisual(tester, opacity: 0, scale: 0.15);
    });
  });

  group('ZoomInDown specifics', () {
    test('curve is fixed to easeInOut', () {
      expect(ZoomInDown(child: testChild()).curve, Curves.easeInOut);
      expect(testChild().zoomInDown().runtimeType, ZoomInDown);
    });

    testWidgets('default from is -1000', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ZoomInDown(manualTrigger: true, controller: c, child: testChild()),
        0,
      );
      expectVisual(tester, dy: -1000, scale: 0.1, opacity: 0);
    });

    testWidgets('opacity is fully visible after 60% of the timeline', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => ZoomInDown(manualTrigger: true, controller: c, child: testChild()),
        0.6,
      );
      expectVisual(tester, opacity: 1);
    });

    testWidgets('moves downward, overshoots below its place and settles back', (WidgetTester tester) async {
      AnimationController? controller;
      await tester.pumpWidget(
        wrap(ZoomInDown(manualTrigger: true, controller: (AnimationController c) => controller = c, child: testChild())),
      );
      double lastY = combinedTransform(tester).entry(1, 3);
      double lastScale = combinedTransform(tester).entry(0, 0);
      for (final double v in <double>[0.05, 0.1, 0.15, 0.2]) {
        controller!.value = v;
        await tester.pump();
        final Matrix4 m = combinedTransform(tester);
        expect(m.entry(1, 3), greaterThan(lastY), reason: 'moves down at $v');
        expect(m.entry(0, 0), greaterThan(lastScale), reason: 'grows at $v');
        lastY = m.entry(1, 3);
        lastScale = m.entry(0, 0);
      }

      double maxY = double.negativeInfinity;
      for (double v = 0; v <= 1; v += 0.05) {
        controller!.value = v;
        await tester.pump();
        final double y = combinedTransform(tester).entry(1, 3);
        if (y > maxY) maxY = y;
      }
      expect(maxY, greaterThan(0), reason: 'overshoots below the final position');
      expect(maxY, lessThanOrEqualTo(60 + tolerance));

      controller!.value = 1;
      await tester.pump();
      expectVisual(tester, dy: 0, scale: 1);
    });
  });
}
