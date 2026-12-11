import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 750);
const Curve _defaultCurve = Curves.easeInCubic;

/// Squeezes the [child], pops it slightly bigger and then shrinks it while
/// fading out, mimicking the `bounceOut` animation from Animate.css.
/// Counterpart of [BounceIn].
class BounceOut extends AnimateDoBaseWidget {
  const BounceOut({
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
  State<BounceOut> createState() => BounceOutState();
}

class BounceOutState extends AnimateDoBaseState<BounceOut> {
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);

    _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.9), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.11), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.11, end: 1.11), weight: 5),
      TweenSequenceItem(tween: Tween(begin: 1.11, end: 0.3), weight: 45),
    ]).animate(curved);

    _opacity = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 55),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 45),
    ]).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.scale(
      scale: _scale.value,
      alignment: Alignment.center,
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension BounceOutExtension on Widget {
  Widget bounceOut({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return BounceOut(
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
