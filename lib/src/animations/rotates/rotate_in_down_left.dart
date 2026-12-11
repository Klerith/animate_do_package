import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const Curve _defaultCurve = Curves.easeOut;

/// Rotates the [child] around its bottom left corner while fading it in,
/// mimicking the `rotateInDownLeft` animation from Animate.css.
class RotateInDownLeft extends AnimateDoBaseWidget {
  const RotateInDownLeft({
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
  State<RotateInDownLeft> createState() => RotateInDownLeftState();
}

class RotateInDownLeftState extends AnimateDoBaseState<RotateInDownLeft> {
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _rotation = Tween<double>(begin: -0.785398, end: 0).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.rotate(
      angle: _rotation.value,
      alignment: Alignment.bottomLeft,
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension RotateInDownLeftExtension on Widget {
  Widget rotateInDownLeft({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return RotateInDownLeft(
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
