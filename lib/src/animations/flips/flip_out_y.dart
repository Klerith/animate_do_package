import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);

/// Flips the [child] around the Y axis while fading it out, mimicking the
/// `flipOutY` animation from Animate.css. Counterpart of [FlipInY].
class FlipOutY extends AnimateDoBaseWidget {
  const FlipOutY({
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
  State<FlipOutY> createState() => FlipOutYState();
}

class FlipOutYState extends AnimateDoBaseState<FlipOutY> {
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
      transform: Matrix4.identity()..rotateY(_rotation.value),
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension FlipOutYExtension on Widget {
  Widget flipOutY({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeIn,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return FlipOutY(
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
