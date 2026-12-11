import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// Wraps [child] with one animation.
typedef AnimationBuilder = Widget Function(Widget child);

/// One animation shown in the gallery.
class AnimationEntry {
  const AnimationEntry(this.name, this.builder);

  final String name;
  final AnimationBuilder builder;
}

/// A group of related animations, mirroring the package folders.
class AnimationCategory {
  const AnimationCategory(this.title, this.icon, this.entries);

  final String title;
  final IconData icon;
  final List<AnimationEntry> entries;
}

/// Every animation exported by `animate_do`, grouped by category.
final List<AnimationCategory> catalog = <AnimationCategory>[
  AnimationCategory(
    'Attention seekers',
    Icons.notifications_active,
    <AnimationEntry>[
      AnimationEntry('Bounce', (Widget c) => Bounce(child: c)),
    AnimationEntry('Breathe', (Widget c) => Breathe(child: c)),
      AnimationEntry('Dance', (Widget c) => Dance(child: c)),
      AnimationEntry('Flash', (Widget c) => Flash(child: c)),
    AnimationEntry('Floating', (Widget c) => Floating(child: c)),
    AnimationEntry('Glitch', (Widget c) => Glitch(child: c)),
    AnimationEntry('HeadShake', (Widget c) => HeadShake(child: c)),
      AnimationEntry('HeartBeat', (Widget c) => HeartBeat(child: c)),
      AnimationEntry('Jello', (Widget c) => Jello(child: c)),
      AnimationEntry('JelloIn', (Widget c) => JelloIn(child: c)),
      AnimationEntry('Pulse', (Widget c) => Pulse(child: c)),
      AnimationEntry('Roulette', (Widget c) => Roulette(child: c)),
      AnimationEntry('RubberBand', (Widget c) => RubberBand(child: c)),
      AnimationEntry('ShakeX', (Widget c) => ShakeX(child: c)),
      AnimationEntry('ShakeY', (Widget c) => ShakeY(child: c)),
      AnimationEntry('Spin', (Widget c) => Spin(child: c)),
      AnimationEntry('SpinPerfect', (Widget c) => SpinPerfect(child: c)),
      AnimationEntry('Swing', (Widget c) => Swing(child: c)),
      AnimationEntry('Tada', (Widget c) => Tada(child: c)),
    AnimationEntry('Wave', (Widget c) => Wave(child: c)),
      AnimationEntry('Wobble', (Widget c) => Wobble(child: c)),
    ],
  ),
  AnimationCategory('Fade in', Icons.gradient, <AnimationEntry>[
    AnimationEntry('FadeIn', (Widget c) => FadeIn(child: c)),
    AnimationEntry('FadeInDown', (Widget c) => FadeInDown(child: c)),
    AnimationEntry('FadeInDownBig', (Widget c) => FadeInDownBig(child: c)),
    AnimationEntry('FadeInUp', (Widget c) => FadeInUp(child: c)),
    AnimationEntry('FadeInUpBig', (Widget c) => FadeInUpBig(child: c)),
    AnimationEntry('FadeInLeft', (Widget c) => FadeInLeft(child: c)),
    AnimationEntry('FadeInLeftBig', (Widget c) => FadeInLeftBig(child: c)),
    AnimationEntry('FadeInRight', (Widget c) => FadeInRight(child: c)),
    AnimationEntry('FadeInRightBig', (Widget c) => FadeInRightBig(child: c)),
  ]),
  AnimationCategory('Fade out', Icons.blur_on, <AnimationEntry>[
    AnimationEntry('FadeOut', (Widget c) => FadeOut(child: c)),
    AnimationEntry('FadeOutDown', (Widget c) => FadeOutDown(child: c)),
    AnimationEntry('FadeOutDownBig', (Widget c) => FadeOutDownBig(child: c)),
    AnimationEntry('FadeOutUp', (Widget c) => FadeOutUp(child: c)),
    AnimationEntry('FadeOutUpBig', (Widget c) => FadeOutUpBig(child: c)),
    AnimationEntry('FadeOutLeft', (Widget c) => FadeOutLeft(child: c)),
    AnimationEntry('FadeOutLeftBig', (Widget c) => FadeOutLeftBig(child: c)),
    AnimationEntry('FadeOutRight', (Widget c) => FadeOutRight(child: c)),
    AnimationEntry('FadeOutRightBig', (Widget c) => FadeOutRightBig(child: c)),
  ]),
  AnimationCategory('Back in', Icons.login, <AnimationEntry>[
    AnimationEntry('BackInDown', (Widget c) => BackInDown(child: c)),
    AnimationEntry('BackInUp', (Widget c) => BackInUp(child: c)),
    AnimationEntry('BackInLeft', (Widget c) => BackInLeft(child: c)),
    AnimationEntry('BackInRight', (Widget c) => BackInRight(child: c)),
  ]),
  AnimationCategory('Back out', Icons.logout, <AnimationEntry>[
    AnimationEntry('BackOutDown', (Widget c) => BackOutDown(child: c)),
    AnimationEntry('BackOutUp', (Widget c) => BackOutUp(child: c)),
    AnimationEntry('BackOutLeft', (Widget c) => BackOutLeft(child: c)),
    AnimationEntry('BackOutRight', (Widget c) => BackOutRight(child: c)),
  ]),
  AnimationCategory('Bounces', Icons.sports_basketball, <AnimationEntry>[
    AnimationEntry('BounceIn', (Widget c) => BounceIn(child: c)),
    AnimationEntry('BounceInDown', (Widget c) => BounceInDown(child: c)),
    AnimationEntry('BounceInUp', (Widget c) => BounceInUp(child: c)),
    AnimationEntry('BounceInLeft', (Widget c) => BounceInLeft(child: c)),
    AnimationEntry('BounceInRight', (Widget c) => BounceInRight(child: c)),
    AnimationEntry('BounceOut', (Widget c) => BounceOut(child: c)),
    AnimationEntry('BounceOutDown', (Widget c) => BounceOutDown(child: c)),
    AnimationEntry('BounceOutUp', (Widget c) => BounceOutUp(child: c)),
    AnimationEntry('BounceOutLeft', (Widget c) => BounceOutLeft(child: c)),
    AnimationEntry('BounceOutRight', (Widget c) => BounceOutRight(child: c)),
  ]),
  AnimationCategory('Elastic in', Icons.waves, <AnimationEntry>[
    AnimationEntry('ElasticIn', (Widget c) => ElasticIn(child: c)),
    AnimationEntry('ElasticInDown', (Widget c) => ElasticInDown(child: c)),
    AnimationEntry('ElasticInUp', (Widget c) => ElasticInUp(child: c)),
    AnimationEntry('ElasticInLeft', (Widget c) => ElasticInLeft(child: c)),
    AnimationEntry('ElasticInRight', (Widget c) => ElasticInRight(child: c)),
  ]),
  AnimationCategory('Flips', Icons.flip, <AnimationEntry>[
    AnimationEntry('FlipInX', (Widget c) => FlipInX(child: c)),
    AnimationEntry('FlipInY', (Widget c) => FlipInY(child: c)),
    AnimationEntry('FlipOutX', (Widget c) => FlipOutX(child: c)),
    AnimationEntry('FlipOutY', (Widget c) => FlipOutY(child: c)),
    AnimationEntry('FlipX', (Widget c) => FlipX(child: c)),
    AnimationEntry('FlipY', (Widget c) => FlipY(child: c)),
  ]),
  AnimationCategory('Slides', Icons.swipe, <AnimationEntry>[
    AnimationEntry('SlideInDown', (Widget c) => SlideInDown(child: c)),
    AnimationEntry('SlideInUp', (Widget c) => SlideInUp(child: c)),
    AnimationEntry('SlideInLeft', (Widget c) => SlideInLeft(child: c)),
    AnimationEntry('SlideInRight', (Widget c) => SlideInRight(child: c)),
    AnimationEntry('SlideOutDown', (Widget c) => SlideOutDown(child: c)),
    AnimationEntry('SlideOutUp', (Widget c) => SlideOutUp(child: c)),
    AnimationEntry('SlideOutLeft', (Widget c) => SlideOutLeft(child: c)),
    AnimationEntry('SlideOutRight', (Widget c) => SlideOutRight(child: c)),
  ]),
  AnimationCategory('Zoom', Icons.zoom_in, <AnimationEntry>[
    AnimationEntry('ZoomIn', (Widget c) => ZoomIn(child: c)),
    AnimationEntry('ZoomInDown', (Widget c) => ZoomInDown(child: c)),
    AnimationEntry('ZoomInUp', (Widget c) => ZoomInUp(child: c)),
    AnimationEntry('ZoomInLeft', (Widget c) => ZoomInLeft(child: c)),
    AnimationEntry('ZoomInRight', (Widget c) => ZoomInRight(child: c)),
    AnimationEntry('ZoomOut', (Widget c) => ZoomOut(child: c)),
    AnimationEntry('ZoomOutDown', (Widget c) => ZoomOutDown(child: c)),
    AnimationEntry('ZoomOutUp', (Widget c) => ZoomOutUp(child: c)),
    AnimationEntry('ZoomOutLeft', (Widget c) => ZoomOutLeft(child: c)),
    AnimationEntry('ZoomOutRight', (Widget c) => ZoomOutRight(child: c)),
  ]),
  AnimationCategory('Light speed', Icons.bolt, <AnimationEntry>[
    AnimationEntry('LightSpeedInLeft', (Widget c) => LightSpeedInLeft(child: c)),
    AnimationEntry('LightSpeedInRight', (Widget c) => LightSpeedInRight(child: c)),
    AnimationEntry('LightSpeedOutLeft', (Widget c) => LightSpeedOutLeft(child: c)),
    AnimationEntry('LightSpeedOutRight', (Widget c) => LightSpeedOutRight(child: c)),
  ]),
  AnimationCategory('Rotates', Icons.rotate_right, <AnimationEntry>[
    AnimationEntry('RotateIn', (Widget c) => RotateIn(child: c)),
    AnimationEntry('RotateInDownLeft', (Widget c) => RotateInDownLeft(child: c)),
    AnimationEntry('RotateInDownRight', (Widget c) => RotateInDownRight(child: c)),
    AnimationEntry('RotateInUpLeft', (Widget c) => RotateInUpLeft(child: c)),
    AnimationEntry('RotateInUpRight', (Widget c) => RotateInUpRight(child: c)),
    AnimationEntry('RotateOut', (Widget c) => RotateOut(child: c)),
    AnimationEntry('RotateOutDownLeft', (Widget c) => RotateOutDownLeft(child: c)),
    AnimationEntry('RotateOutDownRight', (Widget c) => RotateOutDownRight(child: c)),
    AnimationEntry('RotateOutUpLeft', (Widget c) => RotateOutUpLeft(child: c)),
    AnimationEntry('RotateOutUpRight', (Widget c) => RotateOutUpRight(child: c)),
  ]),
  AnimationCategory('Specials', Icons.auto_awesome, <AnimationEntry>[
    AnimationEntry('RollIn', (Widget c) => RollIn(child: c)),
    AnimationEntry('RollOut', (Widget c) => RollOut(child: c)),
    AnimationEntry('Hinge', (Widget c) => Hinge(child: c)),
    AnimationEntry('JackInTheBox', (Widget c) => JackInTheBox(child: c)),
  ]),
  AnimationCategory('Modern', Icons.blur_circular, <AnimationEntry>[
    AnimationEntry('BlurIn', (Widget c) => BlurIn(child: c)),
    AnimationEntry('BlurOut', (Widget c) => BlurOut(child: c)),
    AnimationEntry('PuffIn', (Widget c) => PuffIn(child: c)),
    AnimationEntry('PuffOut', (Widget c) => PuffOut(child: c)),
    AnimationEntry('Pop', (Widget c) => Pop(child: c)),
    AnimationEntry('TiltIn', (Widget c) => TiltIn(child: c)),
    AnimationEntry('RevealIn', (Widget c) => RevealIn(child: c)),
    AnimationEntry('CircularReveal', (Widget c) => CircularReveal(child: c)),
    AnimationEntry('Shimmer', (Widget c) => Shimmer(child: c)),
  ]),
  AnimationCategory('Text & utils', Icons.text_fields, <AnimationEntry>[
    AnimationEntry(
      'Typewriter',
      (Widget c) => Typewriter(cursor: '|', child: const Text('Hello!')),
    ),
    AnimationEntry(
      'staggered',
      (Widget c) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List<Widget>.generate(
          3,
          (_) => const Padding(
            padding: EdgeInsets.all(2),
            child: Square(size: 16),
          ),
        ).staggered(
          (Widget child, Duration delay) =>
              FadeInUp(delay: delay, from: 20, child: child),
          interval: const Duration(milliseconds: 150),
        ),
      ),
    ),
  ]),
  AnimationCategory('Custom', Icons.open_with, <AnimationEntry>[
    AnimationEntry(
      'MoveTo',
      (Widget c) => MoveTo(right: 30, top: 20, child: c),
    ),
    AnimationEntry(
      'MoveToArc',
      (Widget c) => MoveToArc(right: 30, top: 20, child: c),
    ),
  ]),
];
