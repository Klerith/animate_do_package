import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const double _defaultFrom = 300;

/// Rushes the [child] in from the right with a skew that wobbles
/// before settling, mimicking the `lightSpeedInRight` animation from
/// Animate.css.
class LightSpeedInRight extends AnimateDoBaseWidget {
  const LightSpeedInRight({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.from = _defaultFrom,
  });

  /// Horizontal distance (in logical pixels) the child travels.
  final double from;

  @override
  State<LightSpeedInRight> createState() => LightSpeedInRightState();
}

class LightSpeedInRightState extends AnimateDoBaseState<LightSpeedInRight> {
  late Animation<double> _translate;
  late Animation<double> _skew;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);

    _translate = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: widget.from, end: 0), weight: 60),
      TweenSequenceItem(tween: ConstantTween(0), weight: 40),
    ]).animate(curved);

    _skew = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: -0.523599, end: 0.349066), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 0.349066, end: -0.087266), weight: 20),
      TweenSequenceItem(tween: Tween(begin: -0.087266, end: 0.0), weight: 20),
    ]).animate(curved);

    _opacity = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 60),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 40),
    ]).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(
      offset: Offset(_translate.value, 0),
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.skewX(_skew.value),
        child: FadeTransition(opacity: _opacity, child: child),
      ),
    );
  }
}

extension LightSpeedInRightExtension on Widget {
  Widget lightSpeedInRight({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
  }) {
    return LightSpeedInRight(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      from: from,
      child: this,
    );
  }
}
