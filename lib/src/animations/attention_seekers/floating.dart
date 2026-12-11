import 'dart:math' show cos, pi;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 2000);
const Curve _defaultCurve = Curves.linear;
const double _defaultFrom = 8;

/// Makes the [child] hover: it rises by [from] and gently comes back down,
/// with zero speed at both ends so it loops seamlessly with `infinite: true`.
class Floating extends AnimateDoBaseWidget {
  const Floating({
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
    this.from = _defaultFrom,
  });

  /// Height (in logical pixels) the child rises to.
  final double from;

  @override
  State<Floating> createState() => FloatingState();
}

class FloatingState extends AnimateDoBaseState<Floating> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final double t = _progress.value;
    return Transform.translate(
      offset: Offset(0, -widget.from * (1 - cos(2 * pi * t)) / 2),
      child: child,
    );
  }
}

extension FloatingExtension on Widget {
  Widget floating({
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
    double from = _defaultFrom,
  }) {
    return Floating(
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
      from: from,
      child: this,
    );
  }
}
