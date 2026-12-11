import 'dart:ui' show ImageFilter, TileMode;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const double _defaultBlur = 10;

/// Brings the [child] into focus: it starts blurred and transparent and ends
/// sharp and fully visible.
class BlurIn extends AnimateDoBaseWidget {
  const BlurIn({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.blur = _defaultBlur,
  }) : assert(blur >= 0, 'blur must be >= 0');

  /// Initial blur sigma (in logical pixels).
  final double blur;

  @override
  State<BlurIn> createState() => BlurInState();
}

class BlurInState extends AnimateDoBaseState<BlurIn> {
  late Animation<double> _blur;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _blur = Tween<double>(begin: widget.blur, end: 0).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final double sigma = _blur.value;
    return ImageFiltered(
      enabled: sigma > 0,
      imageFilter: ImageFilter.blur(
        sigmaX: sigma,
        sigmaY: sigma,
        tileMode: TileMode.decal,
      ),
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension BlurInExtension on Widget {
  Widget blurIn({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double blur = _defaultBlur,
  }) {
    return BlurIn(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      blur: blur,
      child: this,
    );
  }
}
