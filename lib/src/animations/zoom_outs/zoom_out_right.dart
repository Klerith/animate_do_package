import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const double _defaultFrom = 1000;

/// Shrinks the [child] while pulling it back slightly and then throwing it
/// to the right as it fades out, mimicking the `zoomOutRight` animation from
/// Animate.css.
class ZoomOutRight extends AnimateDoBaseWidget {
  const ZoomOutRight({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.from = _defaultFrom,
  }) : super(curve: Curves.easeInOut);

  /// Distance (in logical pixels) the child travels before disappearing.
  final double from;

  @override
  State<ZoomOutRight> createState() => ZoomOutRightState();
}

class ZoomOutRightState extends AnimateDoBaseState<ZoomOutRight> {
  static const Cubic _easeInCubic = Cubic(0.55, 0.055, 0.675, 0.19);
  static const double _pullBack = -42.0;

  late Animation<double> _opacity;
  late Animation<double> _scale;
  late Animation<double> _translate;

  @override
  void createTweens() {
    _opacity = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(curvedAnimation(const Interval(0.4, 1, curve: Curves.easeIn)));

    _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.475), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 0.475, end: 0.1), weight: 60),
    ]).animate(curvedAnimation(_easeInCubic));

    _translate = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 0.0, end: _pullBack), weight: 40),
      TweenSequenceItem(tween: Tween(begin: _pullBack, end: widget.from), weight: 60),
    ]).animate(curvedAnimation(_easeInCubic));
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(
      offset: Offset(_translate.value, 0),
      child: Transform.scale(
        scale: _scale.value,
        child: FadeTransition(opacity: _opacity, child: child),
      ),
    );
  }
}

extension ZoomOutRightExtension on Widget {
  Widget zoomOutRight({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
  }) {
    return ZoomOutRight(
      key: key,
      duration: duration,
      delay: delay,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      from: from,
      child: this,
    );
  }
}
