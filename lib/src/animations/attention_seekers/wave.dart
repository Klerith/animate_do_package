import 'dart:math' show pi, sin;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1200);
const Curve _defaultCurve = Curves.linear;
const double _defaultAngle = 0.174533;

/// Rocks the [child] back and forth around its bottom center following a
/// sine wave, like a waving hand. Loops seamlessly with `infinite: true`.
class Wave extends AnimateDoBaseWidget {
  const Wave({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.infinite,
    super.manualTrigger,
    super.loopDelay,
    super.controller,
    super.onFinish,
    super.onLoop,
    this.angle = _defaultAngle,
  });

  /// Maximum rotation, in radians (10deg by default).
  final double angle;

  @override
  State<Wave> createState() => WaveState();
}

class WaveState extends AnimateDoBaseState<Wave> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.rotate(
      angle: sin(2 * pi * _progress.value) * widget.angle,
      alignment: Alignment.bottomCenter,
      child: child,
    );
  }
}

extension WaveExtension on Widget {
  Widget wave({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool infinite = false,
    bool manualTrigger = false,
    Duration loopDelay = Duration.zero,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    AnimateDoLoopCallback? onLoop,
    double angle = _defaultAngle,
  }) {
    return Wave(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      infinite: infinite,
      manualTrigger: manualTrigger,
      loopDelay: loopDelay,
      controller: controller,
      onFinish: onFinish,
      onLoop: onLoop,
      angle: angle,
      child: this,
    );
  }
}
