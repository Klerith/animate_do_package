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
    AnimationSpec(
      name: 'ZoomOutUp',
      type: ZoomOutUp,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomOutUp(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomOutUp(child: c),
      extension: (Widget c, AnimParams p) => c.zoomOutUp(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomOutUp(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomOutUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 0, dy: -300),
    ),
    AnimationSpec(
      name: 'ZoomOutDown',
      type: ZoomOutDown,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomOutDown(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomOutDown(child: c),
      extension: (Widget c, AnimParams p) => c.zoomOutDown(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomOutDown(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomOutDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 0, dy: 300),
    ),
    AnimationSpec(
      name: 'ZoomOutLeft',
      type: ZoomOutLeft,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomOutLeft(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.zoomOutLeft(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomOutLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: -300, dy: 0),
    ),
    AnimationSpec(
      name: 'ZoomOutRight',
      type: ZoomOutRight,
      defaultDuration: const Duration(milliseconds: 1000),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomOutRight(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.zoomOutRight(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomOutRight(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomOutRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 300, dy: 0),
    ),
    AnimationSpec(
      name: 'ZoomInUp',
      type: ZoomInUp,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomInUp(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomInUp(child: c),
      extension: (Widget c, AnimParams p) => c.zoomInUp(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomInUp(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 0, dy: 300),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ZoomInLeft',
      type: ZoomInLeft,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomInLeft(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -300, child: c),
      buildDefault: (Widget c) => ZoomInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.zoomInLeft(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -300),
      extensionDefault: (Widget c) => c.zoomInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: -300, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'ZoomInRight',
      type: ZoomInRight,
      defaultDuration: const Duration(milliseconds: 1200),
      defaultCurve: Curves.easeInOut,
      hasCurve: false,
      build: (Widget c, AnimParams p) => ZoomInRight(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300, child: c),
      buildDefault: (Widget c) => ZoomInRight(child: c),
      extension: (Widget c, AnimParams p) => c.zoomInRight(key: p.key, duration: p.duration, delay: p.delay, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 300),
      extensionDefault: (Widget c) => c.zoomInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as ZoomInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0.1, dx: 300, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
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

  group('ZoomOut directional specifics', () {
    test('curve is fixed to easeInOut', () {
      expect(ZoomOutDown(child: testChild()).curve, Curves.easeInOut);
      expect(testChild().zoomOutUp().runtimeType, ZoomOutUp);
    });

    // Builder and exit direction (unit vector) for every directional zoom out.
    final Map<String, (Widget Function(AnimateDoControllerCallback), double, double)> cases =
        <String, (Widget Function(AnimateDoControllerCallback), double, double)>{
      'ZoomOutDown': ((AnimateDoControllerCallback c) => ZoomOutDown(manualTrigger: true, controller: c, child: testChild()), 0, 1),
      'ZoomOutUp': ((AnimateDoControllerCallback c) => ZoomOutUp(manualTrigger: true, controller: c, child: testChild()), 0, -1),
      'ZoomOutLeft': ((AnimateDoControllerCallback c) => ZoomOutLeft(manualTrigger: true, controller: c, child: testChild()), -1, 0),
      'ZoomOutRight': ((AnimateDoControllerCallback c) => ZoomOutRight(manualTrigger: true, controller: c, child: testChild()), 1, 0),
    };

    for (final MapEntry<String, (Widget Function(AnimateDoControllerCallback), double, double)> e in cases.entries) {
      testWidgets('${e.key} pulls back first and exits 1000px away by default', (WidgetTester tester) async {
        final (Widget Function(AnimateDoControllerCallback) builder, double ux, double uy) = e.value;
        final AnimationController controller = await pumpAtValue(tester, builder, 0.3);
        final Matrix4 m = combinedTransform(tester);
        final double along = m.entry(0, 3) * ux + m.entry(1, 3) * uy;
        expect(along, lessThan(0), reason: 'moves against the exit direction first');
        expectVisual(tester, opacity: 1);

        controller.value = 1;
        await tester.pump();
        expectVisual(tester, opacity: 0, scale: 0.1, dx: ux * 1000, dy: uy * 1000);
      });
    }
  });
}
