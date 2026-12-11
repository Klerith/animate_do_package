import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';


void _identity(WidgetTester t) => expectVisual(t, opacity: 1, identity: true);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'BlurIn',
      type: BlurIn,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => BlurIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, blur: 6, child: c),
      buildDefault: (Widget c) => BlurIn(child: c),
      extension: (Widget c, AnimParams p) => c.blurIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, blur: 6),
      extensionDefault: (Widget c) => c.blurIn(),
      props: (Widget w) => <String, Object?>{'blur': (w as BlurIn).blur},
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0, identity: true);
        expectBlur(t, 6);
      },
      atEnd: (WidgetTester t) {
        _identity(t);
        expectBlur(t, 0);
      },
    ),
    AnimationSpec(
      name: 'BlurOut',
      type: BlurOut,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => BlurOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, blur: 6, child: c),
      buildDefault: (Widget c) => BlurOut(child: c),
      extension: (Widget c, AnimParams p) => c.blurOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, blur: 6),
      extensionDefault: (Widget c) => c.blurOut(),
      props: (Widget w) => <String, Object?>{'blur': (w as BlurOut).blur},
      atStart: (WidgetTester t) {
        _identity(t);
        expectBlur(t, 0);
      },
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0, identity: true);
        expectBlur(t, 6);
      },
    ),
    AnimationSpec(
      name: 'PuffIn',
      type: PuffIn,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => PuffIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5, blur: 3, child: c),
      buildDefault: (Widget c) => PuffIn(child: c),
      extension: (Widget c, AnimParams p) => c.puffIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5, blur: 3),
      extensionDefault: (Widget c) => c.puffIn(),
      props: (Widget w) => <String, Object?>{'from': (w as PuffIn).from, 'blur': w.blur},
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0, scale: 1.5);
        expectBlur(t, 3);
      },
      atEnd: (WidgetTester t) {
        _identity(t);
        expectBlur(t, 0);
      },
    ),
    AnimationSpec(
      name: 'PuffOut',
      type: PuffOut,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeIn,
      build: (Widget c, AnimParams p) => PuffOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5, blur: 3, child: c),
      buildDefault: (Widget c) => PuffOut(child: c),
      extension: (Widget c, AnimParams p) => c.puffOut(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: 1.5, blur: 3),
      extensionDefault: (Widget c) => c.puffOut(),
      props: (Widget w) => <String, Object?>{'from': (w as PuffOut).from, 'blur': w.blur},
      atStart: (WidgetTester t) {
        _identity(t);
        expectBlur(t, 0);
      },
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 0, scale: 1.5);
        expectBlur(t, 3);
      },
    ),
    AnimationSpec(
      name: 'Pop',
      type: Pop,
      defaultDuration: const Duration(milliseconds: 400),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => Pop(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, overshoot: 1.2, child: c),
      buildDefault: (Widget c) => Pop(child: c),
      extension: (Widget c, AnimParams p) => c.pop(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, overshoot: 1.2),
      extensionDefault: (Widget c) => c.pop(),
      props: (Widget w) => <String, Object?>{'overshoot': (w as Pop).overshoot},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 0, scale: 0),
      atEnd: _identity,
    ),
    AnimationSpec(
      name: 'TiltIn',
      type: TiltIn,
      defaultDuration: const Duration(milliseconds: 800),
      defaultCurve: Curves.easeOutCubic,
      build: (Widget c, AnimParams p) => TiltIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -0.5, child: c),
      buildDefault: (Widget c) => TiltIn(child: c),
      extension: (Widget c, AnimParams p) => c.tiltIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: -0.5),
      extensionDefault: (Widget c) => c.tiltIn(),
      props: (Widget w) => <String, Object?>{'from': (w as TiltIn).from},
      atStart: (WidgetTester t) {
        expectVisual(t, opacity: 0);
        expectMatrixClose(combinedTransform(t), Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(-0.5));
      },
      atEnd: (WidgetTester t) {
        expectVisual(t, opacity: 1);
        expectMatrixClose(combinedTransform(t), Matrix4.identity()..setEntry(3, 2, 0.001));
      },
    ),
    AnimationSpec(
      name: 'RevealIn',
      type: RevealIn,
      defaultDuration: const Duration(milliseconds: 700),
      defaultCurve: Curves.easeInOutCubic,
      build: (Widget c, AnimParams p) => RevealIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, direction: AxisDirection.left, child: c),
      buildDefault: (Widget c) => RevealIn(child: c),
      extension: (Widget c, AnimParams p) => c.revealIn(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, direction: AxisDirection.left),
      extensionDefault: (Widget c) => c.revealIn(),
      props: (Widget w) => <String, Object?>{'direction': (w as RevealIn).direction},
      atStart: (WidgetTester t) {
        _identity(t);
        expectRectClose(revealedRect(t), const Rect.fromLTWH(10, 0, 0, 10));
      },
      atEnd: (WidgetTester t) {
        _identity(t);
        expectRectClose(revealedRect(t), Offset.zero & testChildSize);
      },
    ),
    AnimationSpec(
      name: 'CircularReveal',
      type: CircularReveal,
      defaultDuration: const Duration(milliseconds: 700),
      defaultCurve: Curves.easeInOut,
      build: (Widget c, AnimParams p) => CircularReveal(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, center: Alignment.topLeft, child: c),
      buildDefault: (Widget c) => CircularReveal(child: c),
      extension: (Widget c, AnimParams p) => c.circularReveal(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, center: Alignment.topLeft),
      extensionDefault: (Widget c) => c.circularReveal(),
      props: (Widget w) => <String, Object?>{'center': (w as CircularReveal).center},
      atStart: (WidgetTester t) {
        _identity(t);
        expectRectClose(revealedPathBounds(t), Rect.zero);
      },
      atEnd: (WidgetTester t) {
        _identity(t);
        expectRectClose(revealedPathBounds(t), Rect.fromCircle(center: Offset.zero, radius: math.sqrt(200)));
      },
    ),
    AnimationSpec(
      name: 'Shimmer',
      type: Shimmer,
      defaultDuration: const Duration(milliseconds: 1500),
      defaultCurve: Curves.easeInOutSine,
      supportsLoop: true,
      build: (Widget c, AnimParams p) => Shimmer(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, highlightColor: const Color(0xFF00FF00), child: c),
      buildDefault: (Widget c) => Shimmer(child: c),
      extension: (Widget c, AnimParams p) => c.shimmer(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, infinite: p.infinite, loopDelay: p.loopDelay, onLoop: p.onLoop, highlightColor: const Color(0xFF00FF00)),
      extensionDefault: (Widget c) => c.shimmer(),
      props: (Widget w) => <String, Object?>{'highlightColor': (w as Shimmer).highlightColor},
      atStart: _identity,
      atEnd: _identity,
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Blur specifics', () {
    testWidgets('BlurIn default blur is 10 and halves at 50%', (WidgetTester tester) async {
      final AnimationController controller = await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BlurIn(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0,
      );
      expectBlur(tester, 10);
      controller.value = 0.5;
      await tester.pump();
      expectBlur(tester, 5);
      expectVisual(tester, opacity: 0.5);
    });

    test('blur must not be negative', () {
      expect(() => BlurIn(blur: -1, child: testChild()), throwsAssertionError);
      expect(() => PuffOut(blur: -1, child: testChild()), throwsAssertionError);
    });

    testWidgets('the child keeps its state when the blur turns off', (WidgetTester tester) async {
      final AnimationController controller = await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => BlurIn(manualTrigger: true, controller: c, child: testChild()),
        0.5,
      );
      final Element before = tester.element(find.byKey(childKey));
      controller.value = 1;
      await tester.pump();
      expect(tester.element(find.byKey(childKey)), same(before));
    });
  });

  group('Pop specifics', () {
    testWidgets('peaks at the overshoot at 60%', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => Pop(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        0.6,
      );
      expectVisual(tester, opacity: 1, scale: 1.1);
    });
  });

  group('RevealIn specifics', () {
    final Map<AxisDirection, Rect> halfway = <AxisDirection, Rect>{
      AxisDirection.right: const Rect.fromLTWH(0, 0, 5, 10),
      AxisDirection.left: const Rect.fromLTWH(5, 0, 5, 10),
      AxisDirection.down: const Rect.fromLTWH(0, 0, 10, 5),
      AxisDirection.up: const Rect.fromLTWH(0, 5, 10, 5),
    };
    for (final MapEntry<AxisDirection, Rect> e in halfway.entries) {
      testWidgets('${e.key.name} shows half the child at 50%', (WidgetTester tester) async {
        await pumpAtValue(
          tester,
          (AnimateDoControllerCallback c) => RevealIn(manualTrigger: true, controller: c, curve: Curves.linear, direction: e.key, child: testChild()),
          0.5,
        );
        expectRectClose(revealedRect(tester), e.value);
      });
    }

    test('default direction is right', () {
      expect(RevealIn(child: testChild()).direction, AxisDirection.right);
    });
  });

  group('CircularReveal specifics', () {
    testWidgets('grows from the center by default', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => CircularReveal(manualTrigger: true, controller: c, curve: Curves.linear, child: testChild()),
        1,
      );
      expectRectClose(
        revealedPathBounds(tester),
        Rect.fromCircle(center: const Offset(5, 5), radius: math.sqrt(50)),
      );
    });
  });

  group('Shimmer specifics', () {
    ShimmerState stateOf(WidgetTester tester) => tester.state<ShimmerState>(find.byType(Shimmer));

    testWidgets('sweeps the band from the left edge to the right edge', (WidgetTester tester) async {
      final AnimationController controller = await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => Shimmer(manualTrigger: true, controller: c, child: testChild()),
        0,
      );
      const Rect bounds = Rect.fromLTWH(0, 0, 100, 10);
      expect(stateOf(tester).gradient.transform!.transform(bounds)!.entry(0, 3), closeTo(-100, tolerance));
      controller.value = 1;
      await tester.pump();
      expect(stateOf(tester).gradient.transform!.transform(bounds)!.entry(0, 3), closeTo(100, tolerance));
    });

    testWidgets('paints only over the child pixels with the given colors', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(Shimmer(baseColor: const Color(0x11000000), highlightColor: const Color(0xFFFF0000), child: testChild())));
      expect(tester.widget<ShaderMask>(find.byType(ShaderMask)).blendMode, BlendMode.srcATop);
      expect(stateOf(tester).gradient.colors, const <Color>[Color(0x11000000), Color(0xFFFF0000), Color(0x11000000)]);
      await tester.pumpAndSettle();
    });

    test('defaults to a translucent white band and does not loop', () {
      final Shimmer s = Shimmer(child: testChild());
      expect(s.baseColor, const Color(0x00FFFFFF));
      expect(s.highlightColor, const Color(0x99FFFFFF));
      expect(s.infinite, isFalse);
    });
  });
}
