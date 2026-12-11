import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const double _defaultFrom = 300;

/// Rushes the [child] out to the right while skewing and fading it,
/// mimicking the `lightSpeedOutRight` animation from Animate.css.
class LightSpeedOutRight extends AnimateDoBaseWidget {
  const LightSpeedOutRight({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = Curves.easeIn,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.from = _defaultFrom,
  });

  /// Horizontal distance (in logical pixels) the child travels.
  final double from;

  @override
  State<LightSpeedOutRight> createState() => LightSpeedOutRightState();
}

class LightSpeedOutRightState extends AnimateDoBaseState<LightSpeedOutRight> {
  late Animation<double> _translate;
  late Animation<double> _skew;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _translate = Tween<double>(begin: 0, end: widget.from).animate(curved);
    _skew = Tween<double>(begin: 0, end: 0.523599).animate(curved);
    _opacity = Tween<double>(begin: 1, end: 0).animate(curved);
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

extension LightSpeedOutRightExtension on Widget {
  Widget lightSpeedOutRight({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeIn,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
  }) {
    return LightSpeedOutRight(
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
