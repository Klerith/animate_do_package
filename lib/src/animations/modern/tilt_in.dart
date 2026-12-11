import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const Curve _defaultCurve = Curves.easeOutCubic;
const double _defaultFrom = -1.047198; // -60deg
const double _perspective = 0.001;

/// Tilts the [child] up into place in 3D: it starts leaning back around the
/// X axis and transparent, and ends flat and fully visible.
class TiltIn extends AnimateDoBaseWidget {
  const TiltIn({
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

  /// Initial rotation around the X axis, in radians. Negative values lean
  /// the top edge away from the viewer.
  final double from;

  @override
  State<TiltIn> createState() => TiltInState();
}

class TiltInState extends AnimateDoBaseState<TiltIn> {
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _rotation = Tween<double>(begin: widget.from, end: 0).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, _perspective)
        ..rotateX(_rotation.value),
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension TiltInExtension on Widget {
  Widget tiltIn({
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
    return TiltIn(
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
