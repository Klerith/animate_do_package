import 'dart:math' show cos, pi;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 2000);
const Curve _defaultCurve = Curves.linear;
const double _defaultTo = 1.05;

/// Makes the [child] breathe: it grows to [to] and shrinks back, with zero
/// speed at both ends so it loops seamlessly with `infinite: true`.
class Breathe extends AnimateDoBaseWidget {
  const Breathe({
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
    this.to = _defaultTo,
  });

  /// Peak scale reached halfway through the cycle.
  final double to;

  @override
  State<Breathe> createState() => BreatheState();
}

class BreatheState extends AnimateDoBaseState<Breathe> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final double t = _progress.value;
    return Transform.scale(
      scale: 1 + (widget.to - 1) * (1 - cos(2 * pi * t)) / 2,
      child: child,
    );
  }
}

extension BreatheExtension on Widget {
  Widget breathe({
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
    double to = _defaultTo,
  }) {
    return Breathe(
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
      to: to,
      child: this,
    );
  }
}
