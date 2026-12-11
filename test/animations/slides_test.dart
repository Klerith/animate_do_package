import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/common_tests.dart';
import '../helpers/harness.dart';

const double _from = 40;
const Duration _duration = Duration(milliseconds: 600);

void main() {
  final List<AnimationSpec> specs = <AnimationSpec>[
    AnimationSpec(
      name: 'SlideInDown',
      type: SlideInDown,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideInDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideInDown(child: c),
      extension: (Widget c, AnimParams p) => c.slideDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideDown(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideInDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, dx: 0, dy: -_from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'SlideInUp',
      type: SlideInUp,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideInUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideInUp(child: c),
      extension: (Widget c, AnimParams p) => c.slideUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideUp(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideInUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, dx: 0, dy: _from),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'SlideInLeft',
      type: SlideInLeft,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideInLeft(child: c),
      extension: (Widget c, AnimParams p) => c.slideInLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideInLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideInLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, dx: -_from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'SlideInRight',
      type: SlideInRight,
      defaultDuration: _duration,
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideInRight(child: c),
      extension: (Widget c, AnimParams p) => c.slideInRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideInRight(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideInRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, dx: _from, dy: 0),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
    ),
    AnimationSpec(
      name: 'SlideOutUp',
      type: SlideOutUp,
      defaultDuration: const Duration(milliseconds: 600),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideOutUp(child: c),
      extension: (Widget c, AnimParams p) => c.slideOutUp(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideOutUp(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideOutUp).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, dx: 0, dy: -_from),
    ),
    AnimationSpec(
      name: 'SlideOutDown',
      type: SlideOutDown,
      defaultDuration: const Duration(milliseconds: 600),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideOutDown(child: c),
      extension: (Widget c, AnimParams p) => c.slideOutDown(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideOutDown(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideOutDown).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, dx: 0, dy: _from),
    ),
    AnimationSpec(
      name: 'SlideOutLeft',
      type: SlideOutLeft,
      defaultDuration: const Duration(milliseconds: 600),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideOutLeft(child: c),
      extension: (Widget c, AnimParams p) => c.slideOutLeft(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideOutLeft(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideOutLeft).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, dx: -_from, dy: 0),
    ),
    AnimationSpec(
      name: 'SlideOutRight',
      type: SlideOutRight,
      defaultDuration: const Duration(milliseconds: 600),
      defaultCurve: Curves.easeOut,
      build: (Widget c, AnimParams p) => SlideOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from, child: c),
      buildDefault: (Widget c) => SlideOutRight(child: c),
      extension: (Widget c, AnimParams p) => c.slideOutRight(key: p.key, duration: p.duration, delay: p.delay, curve: p.curve, animate: p.animate, manualTrigger: p.manualTrigger, controller: p.controller, onFinish: p.onFinish, from: _from),
      extensionDefault: (Widget c) => c.slideOutRight(),
      props: (Widget w) => <String, Object?>{'from': (w as SlideOutRight).from},
      atStart: (WidgetTester t) => expectVisual(t, opacity: 1, identity: true),
      atEnd: (WidgetTester t) => expectVisual(t, opacity: 1, dx: _from, dy: 0),
    ),
  ];

  specs.forEach(runCommonAnimationTests);

  group('Slide specifics', () {
    testWidgets('slides never touch opacity', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(SlideInDown(child: testChild())));
      expect(find.byType(Opacity), findsNothing);
      expect(find.byType(FadeTransition), findsNothing);
      await tester.pumpAndSettle();
    });

    testWidgets('translation is interpolated linearly with a linear curve', (WidgetTester tester) async {
      await pumpAtValue(
        tester,
        (AnimateDoControllerCallback c) => SlideInLeft(manualTrigger: true, controller: c, curve: Curves.linear, from: 200, child: testChild()),
        0.25,
      );
      expectVisual(tester, dx: -150, dy: 0);
    });

    testWidgets('default from is 100 in every direction', (WidgetTester tester) async {
      final Map<Widget Function(AnimateDoControllerCallback), Offset> cases = <Widget Function(AnimateDoControllerCallback), Offset>{
        (AnimateDoControllerCallback c) => SlideInDown(manualTrigger: true, controller: c, child: testChild()): const Offset(0, -100),
        (AnimateDoControllerCallback c) => SlideInUp(manualTrigger: true, controller: c, child: testChild()): const Offset(0, 100),
        (AnimateDoControllerCallback c) => SlideInLeft(manualTrigger: true, controller: c, child: testChild()): const Offset(-100, 0),
        (AnimateDoControllerCallback c) => SlideInRight(manualTrigger: true, controller: c, child: testChild()): const Offset(100, 0),
      };
      for (final MapEntry<Widget Function(AnimateDoControllerCallback), Offset> e in cases.entries) {
        await pumpAtValue(tester, e.key, 0);
        expectVisual(tester, dx: e.value.dx, dy: e.value.dy);
      }
    });
  });
}
