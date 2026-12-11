import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);

/// Flips the [child] around the X axis while fading it out, mimicking the
/// `flipOutX` animation from Animate.css. Counterpart of [FlipInX].
class FlipOutX extends AnimateDoBaseWidget {
  const FlipOutX({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = Curves.easeIn,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
  });

  @override
  State<FlipOutX> createState() => FlipOutXState();
}

class FlipOutXState extends AnimateDoBaseState<FlipOutX> {
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    _rotation = Tween<double>(
      begin: 0,
      end: 1.5,
    ).animate(curvedAnimation(widget.curve));
    _opacity = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(curvedAnimation(const Interval(0.35, 1)));
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform(
      alignment: FractionalOffset.center,
      transform: Matrix4.identity()..rotateX(_rotation.value),
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension FlipOutXExtension on Widget {
  Widget flipOutX({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeIn,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return FlipOutX(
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
