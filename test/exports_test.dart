import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/harness.dart';

/// Every public widget and its sugar-syntax counterpart, reachable from the
/// single `package:animate_do/animate_do.dart` import.
final Map<String, List<Widget Function(Widget)>> _publicApi = <String, List<Widget Function(Widget)>>{
  // Attention seekers
  'Bounce': <Widget Function(Widget)>[(Widget c) => Bounce(child: c), (Widget c) => c.bounce()],
  'Dance': <Widget Function(Widget)>[(Widget c) => Dance(child: c), (Widget c) => c.dance()],
  'Flash': <Widget Function(Widget)>[(Widget c) => Flash(child: c), (Widget c) => c.flash()],
  'HeadShake': <Widget Function(Widget)>[(Widget c) => HeadShake(child: c), (Widget c) => c.headShake()],
  'HeartBeat': <Widget Function(Widget)>[(Widget c) => HeartBeat(child: c), (Widget c) => c.heartBeat()],
  'Jello': <Widget Function(Widget)>[(Widget c) => Jello(child: c), (Widget c) => c.jello()],
  'JelloIn': <Widget Function(Widget)>[(Widget c) => JelloIn(child: c), (Widget c) => c.jelloIn()],
  'Pulse': <Widget Function(Widget)>[(Widget c) => Pulse(child: c), (Widget c) => c.pulse()],
  'Roulette': <Widget Function(Widget)>[(Widget c) => Roulette(child: c), (Widget c) => c.roulette()],
  'RubberBand': <Widget Function(Widget)>[(Widget c) => RubberBand(child: c), (Widget c) => c.rubberBand()],
  'ShakeX': <Widget Function(Widget)>[(Widget c) => ShakeX(child: c), (Widget c) => c.shakeX()],
  'ShakeY': <Widget Function(Widget)>[(Widget c) => ShakeY(child: c), (Widget c) => c.shakeY()],
  'Spin': <Widget Function(Widget)>[(Widget c) => Spin(child: c), (Widget c) => c.spin()],
  'SpinPerfect': <Widget Function(Widget)>[(Widget c) => SpinPerfect(child: c), (Widget c) => c.spinPerfect()],
  'Swing': <Widget Function(Widget)>[(Widget c) => Swing(child: c), (Widget c) => c.swing()],
  'Tada': <Widget Function(Widget)>[(Widget c) => Tada(child: c), (Widget c) => c.tada()],
  'Wobble': <Widget Function(Widget)>[(Widget c) => Wobble(child: c), (Widget c) => c.wobble()],
  // Back ins / outs
  'BackInDown': <Widget Function(Widget)>[(Widget c) => BackInDown(child: c), (Widget c) => c.backInDown()],
  'BackInUp': <Widget Function(Widget)>[(Widget c) => BackInUp(child: c), (Widget c) => c.backInUp()],
  'BackInLeft': <Widget Function(Widget)>[(Widget c) => BackInLeft(child: c), (Widget c) => c.backInLeft()],
  'BackInRight': <Widget Function(Widget)>[(Widget c) => BackInRight(child: c), (Widget c) => c.backInRight()],
  'BackOutDown': <Widget Function(Widget)>[(Widget c) => BackOutDown(child: c), (Widget c) => c.backOutDown()],
  'BackOutUp': <Widget Function(Widget)>[(Widget c) => BackOutUp(child: c), (Widget c) => c.backOutUp()],
  'BackOutLeft': <Widget Function(Widget)>[(Widget c) => BackOutLeft(child: c), (Widget c) => c.backOutLeft()],
  'BackOutRight': <Widget Function(Widget)>[(Widget c) => BackOutRight(child: c), (Widget c) => c.backOutRight()],
  // Bounces
  'BounceIn': <Widget Function(Widget)>[(Widget c) => BounceIn(child: c), (Widget c) => c.bounceIn()],
  'BounceInDown': <Widget Function(Widget)>[(Widget c) => BounceInDown(child: c), (Widget c) => c.bounceInDown()],
  'BounceInUp': <Widget Function(Widget)>[(Widget c) => BounceInUp(child: c), (Widget c) => c.bounceInUp()],
  'BounceInLeft': <Widget Function(Widget)>[(Widget c) => BounceInLeft(child: c), (Widget c) => c.bounceInLeft()],
  'BounceInRight': <Widget Function(Widget)>[(Widget c) => BounceInRight(child: c), (Widget c) => c.bounceInRight()],
  'BounceOut': <Widget Function(Widget)>[(Widget c) => BounceOut(child: c), (Widget c) => c.bounceOut()],
  'BounceOutUp': <Widget Function(Widget)>[(Widget c) => BounceOutUp(child: c), (Widget c) => c.bounceOutUp()],
  'BounceOutDown': <Widget Function(Widget)>[(Widget c) => BounceOutDown(child: c), (Widget c) => c.bounceOutDown()],
  'BounceOutLeft': <Widget Function(Widget)>[(Widget c) => BounceOutLeft(child: c), (Widget c) => c.bounceOutLeft()],
  'BounceOutRight': <Widget Function(Widget)>[(Widget c) => BounceOutRight(child: c), (Widget c) => c.bounceOutRight()],
  // Elastics
  'ElasticIn': <Widget Function(Widget)>[(Widget c) => ElasticIn(child: c), (Widget c) => c.elasticIn()],
  'ElasticInDown': <Widget Function(Widget)>[(Widget c) => ElasticInDown(child: c), (Widget c) => c.elasticInDown()],
  'ElasticInUp': <Widget Function(Widget)>[(Widget c) => ElasticInUp(child: c), (Widget c) => c.elasticInUp()],
  'ElasticInLeft': <Widget Function(Widget)>[(Widget c) => ElasticInLeft(child: c), (Widget c) => c.elasticInLeft()],
  'ElasticInRight': <Widget Function(Widget)>[(Widget c) => ElasticInRight(child: c), (Widget c) => c.elasticInRight()],
  // Fade ins
  'FadeIn': <Widget Function(Widget)>[(Widget c) => FadeIn(child: c), (Widget c) => c.fadeIn()],
  'FadeInDown': <Widget Function(Widget)>[(Widget c) => FadeInDown(child: c), (Widget c) => c.fadeInDown()],
  'FadeInDownBig': <Widget Function(Widget)>[(Widget c) => FadeInDownBig(child: c), (Widget c) => c.fadeInDownBig()],
  'FadeInUp': <Widget Function(Widget)>[(Widget c) => FadeInUp(child: c), (Widget c) => c.fadeInUp()],
  'FadeInUpBig': <Widget Function(Widget)>[(Widget c) => FadeInUpBig(child: c), (Widget c) => c.fadeInUpBig()],
  'FadeInLeft': <Widget Function(Widget)>[(Widget c) => FadeInLeft(child: c), (Widget c) => c.fadeInLeft()],
  'FadeInLeftBig': <Widget Function(Widget)>[(Widget c) => FadeInLeftBig(child: c), (Widget c) => c.fadeInLeftBig()],
  'FadeInRight': <Widget Function(Widget)>[(Widget c) => FadeInRight(child: c), (Widget c) => c.fadeInRight()],
  'FadeInRightBig': <Widget Function(Widget)>[(Widget c) => FadeInRightBig(child: c), (Widget c) => c.fadeInRightBig()],
  // Fade outs
  'FadeOut': <Widget Function(Widget)>[(Widget c) => FadeOut(child: c), (Widget c) => c.fadeOut()],
  'FadeOutDown': <Widget Function(Widget)>[(Widget c) => FadeOutDown(child: c), (Widget c) => c.fadeOutDown()],
  'FadeOutDownBig': <Widget Function(Widget)>[(Widget c) => FadeOutDownBig(child: c), (Widget c) => c.fadeOutDownBig()],
  'FadeOutUp': <Widget Function(Widget)>[(Widget c) => FadeOutUp(child: c), (Widget c) => c.fadeOutUp()],
  'FadeOutUpBig': <Widget Function(Widget)>[(Widget c) => FadeOutUpBig(child: c), (Widget c) => c.fadeOutUpBig()],
  'FadeOutLeft': <Widget Function(Widget)>[(Widget c) => FadeOutLeft(child: c), (Widget c) => c.fadeOutLeft()],
  'FadeOutLeftBig': <Widget Function(Widget)>[(Widget c) => FadeOutLeftBig(child: c), (Widget c) => c.fadeOutLeftBig()],
  'FadeOutRight': <Widget Function(Widget)>[(Widget c) => FadeOutRight(child: c), (Widget c) => c.fadeOutRight()],
  'FadeOutRightBig': <Widget Function(Widget)>[(Widget c) => FadeOutRightBig(child: c), (Widget c) => c.fadeOutRightBig()],
  // Flips
  'FlipInX': <Widget Function(Widget)>[(Widget c) => FlipInX(child: c), (Widget c) => c.flipInX()],
  'FlipInY': <Widget Function(Widget)>[(Widget c) => FlipInY(child: c), (Widget c) => c.flipInY()],
  'FlipOutX': <Widget Function(Widget)>[(Widget c) => FlipOutX(child: c), (Widget c) => c.flipOutX()],
  'FlipOutY': <Widget Function(Widget)>[(Widget c) => FlipOutY(child: c), (Widget c) => c.flipOutY()],
  'LightSpeedInLeft': <Widget Function(Widget)>[(Widget c) => LightSpeedInLeft(child: c), (Widget c) => c.lightSpeedInLeft()],
  'LightSpeedInRight': <Widget Function(Widget)>[(Widget c) => LightSpeedInRight(child: c), (Widget c) => c.lightSpeedInRight()],
  'LightSpeedOutLeft': <Widget Function(Widget)>[(Widget c) => LightSpeedOutLeft(child: c), (Widget c) => c.lightSpeedOutLeft()],
  'LightSpeedOutRight': <Widget Function(Widget)>[(Widget c) => LightSpeedOutRight(child: c), (Widget c) => c.lightSpeedOutRight()],
  'RotateIn': <Widget Function(Widget)>[(Widget c) => RotateIn(child: c), (Widget c) => c.rotateIn()],
  'RotateInDownLeft': <Widget Function(Widget)>[(Widget c) => RotateInDownLeft(child: c), (Widget c) => c.rotateInDownLeft()],
  'RotateInDownRight': <Widget Function(Widget)>[(Widget c) => RotateInDownRight(child: c), (Widget c) => c.rotateInDownRight()],
  'RotateInUpLeft': <Widget Function(Widget)>[(Widget c) => RotateInUpLeft(child: c), (Widget c) => c.rotateInUpLeft()],
  'RotateInUpRight': <Widget Function(Widget)>[(Widget c) => RotateInUpRight(child: c), (Widget c) => c.rotateInUpRight()],
  'RotateOut': <Widget Function(Widget)>[(Widget c) => RotateOut(child: c), (Widget c) => c.rotateOut()],
  'RotateOutDownLeft': <Widget Function(Widget)>[(Widget c) => RotateOutDownLeft(child: c), (Widget c) => c.rotateOutDownLeft()],
  'RotateOutDownRight': <Widget Function(Widget)>[(Widget c) => RotateOutDownRight(child: c), (Widget c) => c.rotateOutDownRight()],
  'RotateOutUpLeft': <Widget Function(Widget)>[(Widget c) => RotateOutUpLeft(child: c), (Widget c) => c.rotateOutUpLeft()],
  'RotateOutUpRight': <Widget Function(Widget)>[(Widget c) => RotateOutUpRight(child: c), (Widget c) => c.rotateOutUpRight()],
  'RollIn': <Widget Function(Widget)>[(Widget c) => RollIn(child: c), (Widget c) => c.rollIn()],
  'RollOut': <Widget Function(Widget)>[(Widget c) => RollOut(child: c), (Widget c) => c.rollOut()],
  'Hinge': <Widget Function(Widget)>[(Widget c) => Hinge(child: c), (Widget c) => c.hinge()],
  'JackInTheBox': <Widget Function(Widget)>[(Widget c) => JackInTheBox(child: c), (Widget c) => c.jackInTheBox()],
  'BlurIn': <Widget Function(Widget)>[(Widget c) => BlurIn(child: c), (Widget c) => c.blurIn()],
  'BlurOut': <Widget Function(Widget)>[(Widget c) => BlurOut(child: c), (Widget c) => c.blurOut()],
  'PuffIn': <Widget Function(Widget)>[(Widget c) => PuffIn(child: c), (Widget c) => c.puffIn()],
  'PuffOut': <Widget Function(Widget)>[(Widget c) => PuffOut(child: c), (Widget c) => c.puffOut()],
  'Pop': <Widget Function(Widget)>[(Widget c) => Pop(child: c), (Widget c) => c.pop()],
  'TiltIn': <Widget Function(Widget)>[(Widget c) => TiltIn(child: c), (Widget c) => c.tiltIn()],
  'RevealIn': <Widget Function(Widget)>[(Widget c) => RevealIn(child: c), (Widget c) => c.revealIn()],
  'CircularReveal': <Widget Function(Widget)>[(Widget c) => CircularReveal(child: c), (Widget c) => c.circularReveal()],
  'Floating': <Widget Function(Widget)>[(Widget c) => Floating(child: c), (Widget c) => c.floating()],
  'Breathe': <Widget Function(Widget)>[(Widget c) => Breathe(child: c), (Widget c) => c.breathe()],
  'Wave': <Widget Function(Widget)>[(Widget c) => Wave(child: c), (Widget c) => c.wave()],
  'Glitch': <Widget Function(Widget)>[(Widget c) => Glitch(child: c), (Widget c) => c.glitch()],
  'Shimmer': <Widget Function(Widget)>[(Widget c) => Shimmer(child: c), (Widget c) => c.shimmer()],
  'FlipX': <Widget Function(Widget)>[(Widget c) => FlipX(child: c), (Widget c) => c.flipX()],
  'FlipY': <Widget Function(Widget)>[(Widget c) => FlipY(child: c), (Widget c) => c.flipY()],
  // Slides
  'SlideInDown': <Widget Function(Widget)>[(Widget c) => SlideInDown(child: c), (Widget c) => c.slideDown()],
  'SlideInUp': <Widget Function(Widget)>[(Widget c) => SlideInUp(child: c), (Widget c) => c.slideUp()],
  'SlideInLeft': <Widget Function(Widget)>[(Widget c) => SlideInLeft(child: c), (Widget c) => c.slideInLeft()],
  'SlideInRight': <Widget Function(Widget)>[(Widget c) => SlideInRight(child: c), (Widget c) => c.slideInRight()],
  'SlideOutUp': <Widget Function(Widget)>[(Widget c) => SlideOutUp(child: c), (Widget c) => c.slideOutUp()],
  'SlideOutDown': <Widget Function(Widget)>[(Widget c) => SlideOutDown(child: c), (Widget c) => c.slideOutDown()],
  'SlideOutLeft': <Widget Function(Widget)>[(Widget c) => SlideOutLeft(child: c), (Widget c) => c.slideOutLeft()],
  'SlideOutRight': <Widget Function(Widget)>[(Widget c) => SlideOutRight(child: c), (Widget c) => c.slideOutRight()],
  // Zooms
  'ZoomIn': <Widget Function(Widget)>[(Widget c) => ZoomIn(child: c), (Widget c) => c.zoomIn()],
  'ZoomInDown': <Widget Function(Widget)>[(Widget c) => ZoomInDown(child: c), (Widget c) => c.zoomInDown()],
  'ZoomInUp': <Widget Function(Widget)>[(Widget c) => ZoomInUp(child: c), (Widget c) => c.zoomInUp()],
  'ZoomInLeft': <Widget Function(Widget)>[(Widget c) => ZoomInLeft(child: c), (Widget c) => c.zoomInLeft()],
  'ZoomInRight': <Widget Function(Widget)>[(Widget c) => ZoomInRight(child: c), (Widget c) => c.zoomInRight()],
  'ZoomOut': <Widget Function(Widget)>[(Widget c) => ZoomOut(child: c), (Widget c) => c.zoomOut()],
  'ZoomOutUp': <Widget Function(Widget)>[(Widget c) => ZoomOutUp(child: c), (Widget c) => c.zoomOutUp()],
  'ZoomOutDown': <Widget Function(Widget)>[(Widget c) => ZoomOutDown(child: c), (Widget c) => c.zoomOutDown()],
  'ZoomOutLeft': <Widget Function(Widget)>[(Widget c) => ZoomOutLeft(child: c), (Widget c) => c.zoomOutLeft()],
  'ZoomOutRight': <Widget Function(Widget)>[(Widget c) => ZoomOutRight(child: c), (Widget c) => c.zoomOutRight()],
  // Custom
  'MoveTo': <Widget Function(Widget)>[(Widget c) => MoveTo(child: c), (Widget c) => c.moveTo()],
  'MoveToArc': <Widget Function(Widget)>[(Widget c) => MoveToArc(child: c), (Widget c) => c.moveToArc()],
};

void main() {
  test('public API exposes ${_publicApi.length} animations', () {
    expect(_publicApi.length, 115);
  });

  for (final MapEntry<String, List<Widget Function(Widget)>> e in _publicApi.entries) {
    testWidgets('${e.key}: class and sugar syntax render the child and settle', (WidgetTester tester) async {
      final Widget cls = e.value[0](testChild());
      final Widget sugar = e.value[1](testChild());
      expect(cls.runtimeType.toString(), e.key);
      expect(sugar.runtimeType, cls.runtimeType);

      for (final Widget w in <Widget>[cls, sugar]) {
        await tester.pumpWidget(wrap(w));
        expect(find.byKey(childKey), findsOneWidget);
        await tester.pumpAndSettle();
        expect(find.byKey(childKey), findsOneWidget);
        await tester.pumpWidget(wrap(const SizedBox.shrink()));
      }
      expect(tester.takeException(), isNull);
    });
  }

  group('types', () {
    test('AnimateDoDirection has forward and backward', () {
      expect(AnimateDoDirection.values, <AnimateDoDirection>[
        AnimateDoDirection.forward,
        AnimateDoDirection.backward,
      ]);
    });

    test('typedefs are exported and usable', () {
      AnimationController? received;
      AnimateDoDirection? direction;
      bool looped = false;
      final AnimationController c = AnimationController(vsync: const TestVSync());
      void invoke(
        AnimateDoControllerCallback controller,
        AnimateDoFinishCallback onFinish,
        AnimateDoLoopCallback onLoop,
      ) {
        controller(c);
        onFinish(AnimateDoDirection.backward);
        onLoop();
      }

      invoke(
        (AnimationController x) => received = x,
        (AnimateDoDirection d) => direction = d,
        () => looped = true,
      );
      expect(received, same(c));
      expect(direction, AnimateDoDirection.backward);
      expect(looped, isTrue);
      c.dispose();
    });
  });
}
