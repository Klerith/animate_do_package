import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const Curve _defaultCurve = Curves.easeIn;

/// Rotates the [child] around its bottom right corner while fading it out,
/// mimicking the `rotateOutDownRight` animation from Animate.css.
class RotateOutDownRight extends AnimateDoBaseWidget {
  const RotateOutDownRight({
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
  State<RotateOutDownRight> createState() => RotateOutDownRightState();
}

class RotateOutDownRightState extends AnimateDoBaseState<RotateOutDownRight> {
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _rotation = Tween<double>(begin: 0, end: -0.785398).animate(curved);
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

extension RotateOutDownRightExtension on Widget {
  Widget rotateOutDownRight({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return RotateOutDownRight(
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
