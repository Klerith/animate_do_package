import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const double _defaultFrom = 300;
const double _angle = -2.094395; // -120deg

/// Rolls the [child] in from the left like a wheel while fading it in,
/// mimicking the `rollIn` animation from Animate.css.
class RollIn extends AnimateDoBaseWidget {
  const RollIn({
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

  /// Horizontal distance (in logical pixels) the child rolls from.
  final double from;

  @override
  State<RollIn> createState() => RollInState();
}

class RollInState extends AnimateDoBaseState<RollIn> {
  late Animation<double> _translate;
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _translate = Tween<double>(begin: -widget.from, end: 0).animate(curved);
    _rotation = Tween<double>(begin: _angle, end: 0).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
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

extension RollInExtension on Widget {
  Widget rollIn({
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
    return RollIn(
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
