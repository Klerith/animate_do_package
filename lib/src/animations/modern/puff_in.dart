import 'dart:ui' show ImageFilter, TileMode;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const double _defaultFrom = 2;
const double _defaultBlur = 4;

/// Shrinks the [child] from a big, blurred and transparent state down to its
/// natural size, like a puff of smoke settling. Inspired by `puffIn` from
/// magic.css.
class PuffIn extends AnimateDoBaseWidget {
  const PuffIn({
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
    this.blur = _defaultBlur,
  }) : assert(blur >= 0, 'blur must be >= 0');

  /// Initial scale.
  final double from;

  /// Initial blur sigma (in logical pixels).
  final double blur;

  @override
  State<PuffIn> createState() => PuffInState();
}

class PuffInState extends AnimateDoBaseState<PuffIn> {
  late Animation<double> _scale;
  late Animation<double> _blur;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _scale = Tween<double>(begin: widget.from, end: 1).animate(curved);
    _blur = Tween<double>(begin: widget.blur, end: 0).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final double sigma = _blur.value;
    return Transform.scale(
      scale: _scale.value,
      child: ImageFiltered(
        enabled: sigma > 0,
        imageFilter: ImageFilter.blur(
          sigmaX: sigma,
          sigmaY: sigma,
          tileMode: TileMode.decal,
        ),
        child: FadeTransition(opacity: _opacity, child: child),
      ),
    );
  }
}

extension PuffInExtension on Widget {
  Widget puffIn({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
    double blur = _defaultBlur,
  }) {
    return PuffIn(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      from: from,
      blur: blur,
      child: this,
    );
  }
}
