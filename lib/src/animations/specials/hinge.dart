import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 2000);
const Curve _defaultCurve = Curves.easeInOut;
const double _defaultFrom = 700;

const double _deg80 = 1.396263;
const double _deg60 = 1.047198;

/// Swings the [child] from its top left corner like a door coming off its
/// hinge, then drops it while fading out, mimicking the `hinge` animation
/// from Animate.css.
class Hinge extends AnimateDoBaseWidget {
  const Hinge({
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

  /// Vertical distance (in logical pixels) the child falls.
  final double from;

  @override
  State<Hinge> createState() => HingeState();
}

class HingeState extends AnimateDoBaseState<Hinge> {
  late Animation<double> _rotation;
  late Animation<double> _translate;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);

    _rotation = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 0.0, end: _deg80), weight: 20),
      TweenSequenceItem(tween: Tween(begin: _deg80, end: _deg60), weight: 20),
      TweenSequenceItem(tween: Tween(begin: _deg60, end: _deg80), weight: 20),
      TweenSequenceItem(tween: Tween(begin: _deg80, end: _deg60), weight: 20),
      TweenSequenceItem(tween: Tween(begin: _deg60, end: 0.0), weight: 20),
    ]).animate(curved);

    _translate = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: ConstantTween(0), weight: 80),
      TweenSequenceItem(tween: Tween(begin: 0, end: widget.from), weight: 20),
    ]).animate(curved);

    _opacity = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: ConstantTween(1), weight: 80),
      TweenSequenceItem(tween: Tween(begin: 1, end: 0), weight: 20),
    ]).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(
      offset: Offset(0, _translate.value),
      child: Transform.rotate(
        angle: _rotation.value,
        alignment: Alignment.topLeft,
        child: FadeTransition(opacity: _opacity, child: child),
      ),
    );
  }
}

extension HingeExtension on Widget {
  Widget hinge({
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
    return Hinge(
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
