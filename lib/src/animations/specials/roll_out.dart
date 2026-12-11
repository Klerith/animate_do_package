import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const Curve _defaultCurve = Curves.easeIn;
const double _defaultFrom = 300;
const double _angle = 2.094395; // 120deg

/// Rolls the [child] out to the right like a wheel while fading it out,
/// mimicking the `rollOut` animation from Animate.css.
class RollOut extends AnimateDoBaseWidget {
  const RollOut({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.from = _defaultFrom,
  });

  /// Horizontal distance (in logical pixels) the child rolls away.
  final double from;

  @override
  State<RollOut> createState() => RollOutState();
}

class RollOutState extends AnimateDoBaseState<RollOut> {
  late Animation<double> _translate;
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _translate = Tween<double>(begin: 0, end: widget.from).animate(curved);
    _rotation = Tween<double>(begin: 0, end: _angle).animate(curved);
    _opacity = Tween<double>(begin: 1, end: 0).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(
      offset: Offset(_translate.value, 0),
      child: Transform.rotate(
        angle: _rotation.value,
        child: FadeTransition(opacity: _opacity, child: child),
      ),
    );
  }
}

extension RollOutExtension on Widget {
  Widget rollOut({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
  }) {
    return RollOut(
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
