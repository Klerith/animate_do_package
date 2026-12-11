import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 400);
const double _defaultOvershoot = 1.1;

/// Pops the [child] in: it grows from nothing slightly past its natural size
/// and settles back. Handy for badges, chips and buttons.
class Pop extends AnimateDoBaseWidget {
  const Pop({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.overshoot = _defaultOvershoot,
  });

  /// Peak scale reached at 60% of the timeline before settling at 1.
  final double overshoot;

  @override
  State<Pop> createState() => PopState();
}

class PopState extends AnimateDoBaseState<Pop> {
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 0, end: widget.overshoot), weight: 60),
      TweenSequenceItem(tween: Tween(begin: widget.overshoot, end: 1), weight: 40),
    ]).animate(curved);
    _opacity = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem(tween: Tween(begin: 0, end: 1), weight: 40),
      TweenSequenceItem(tween: ConstantTween(1), weight: 60),
    ]).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.scale(
      scale: _scale.value,
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension PopExtension on Widget {
  Widget pop({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double overshoot = _defaultOvershoot,
  }) {
    return Pop(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      overshoot: overshoot,
      child: this,
    );
  }
}
