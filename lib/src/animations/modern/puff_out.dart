import 'dart:ui' show ImageFilter, TileMode;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const Curve _defaultCurve = Curves.easeIn;
const double _defaultFrom = 2;
const double _defaultBlur = 4;

/// Grows the [child] while blurring and fading it out, like a puff of smoke
/// dissipating. Inspired by `puffOut` from magic.css. Counterpart of
/// [PuffIn].
class PuffOut extends AnimateDoBaseWidget {
  const PuffOut({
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
    this.blur = _defaultBlur,
  }) : assert(blur >= 0, 'blur must be >= 0');

  /// Final scale.
  final double from;

  /// Final blur sigma (in logical pixels).
  final double blur;

  @override
  State<PuffOut> createState() => PuffOutState();
}

class PuffOutState extends AnimateDoBaseState<PuffOut> {
  late Animation<double> _scale;
  late Animation<double> _blur;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _scale = Tween<double>(begin: 1, end: widget.from).animate(curved);
    _blur = Tween<double>(begin: 0, end: widget.blur).animate(curved);
    _opacity = Tween<double>(begin: 1, end: 0).animate(curved);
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

extension PuffOutExtension on Widget {
  Widget puffOut({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
    double blur = _defaultBlur,
  }) {
    return PuffOut(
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
