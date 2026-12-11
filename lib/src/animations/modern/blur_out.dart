import 'dart:ui' show ImageFilter, TileMode;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 800);
const Curve _defaultCurve = Curves.easeIn;
const double _defaultBlur = 10;

/// Takes the [child] out of focus: it gets blurred while it fades out.
/// Counterpart of [BlurIn].
class BlurOut extends AnimateDoBaseWidget {
  const BlurOut({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.blur = _defaultBlur,
  }) : assert(blur >= 0, 'blur must be >= 0');

  /// Final blur sigma (in logical pixels).
  final double blur;

  @override
  State<BlurOut> createState() => BlurOutState();
}

class BlurOutState extends AnimateDoBaseState<BlurOut> {
  late Animation<double> _blur;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _blur = Tween<double>(begin: 0, end: widget.blur).animate(curved);
    _opacity = Tween<double>(begin: 1, end: 0).animate(curved);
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

extension BlurOutExtension on Widget {
  Widget blurOut({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double blur = _defaultBlur,
  }) {
    return BlurOut(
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
