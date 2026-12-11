import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const Curve _defaultCurve = Curves.easeIn;

/// Rotates the [child] around its bottom right corner while fading it out,
/// mimicking the `rotateOutUpRight` animation from Animate.css.
class RotateOutUpRight extends AnimateDoBaseWidget {
  const RotateOutUpRight({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
  });

  @override
  State<RotateOutUpRight> createState() => RotateOutUpRightState();
}

class RotateOutUpRightState extends AnimateDoBaseState<RotateOutUpRight> {
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _rotation = Tween<double>(begin: 0, end: 1.570796).animate(curved);
    _opacity = Tween<double>(begin: 1, end: 0).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.rotate(
      angle: _rotation.value,
      alignment: Alignment.bottomRight,
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension RotateOutUpRightExtension on Widget {
  Widget rotateOutUpRight({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return RotateOutUpRight(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      child: this,
    );
  }
}
