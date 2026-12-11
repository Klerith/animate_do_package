import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1500);
const Curve _defaultCurve = Curves.easeInOutSine;
const Color _defaultBaseColor = Color(0x00FFFFFF);
const Color _defaultHighlightColor = Color(0x99FFFFFF);

/// Sweeps a diagonal band of light across the [child], from left to right.
///
/// The band is painted on top of the child's own pixels only (transparent
/// areas stay transparent), so it works on images, text and skeleton
/// placeholders alike. Use `infinite: true` for a loading shimmer, or leave
/// it off for a single shine.
class Shimmer extends AnimateDoBaseWidget {
  const Shimmer({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.infinite,
    super.manualTrigger,
    super.loopDelay,
    super.controller,
    super.onFinish,
    super.onLoop,
    this.baseColor = _defaultBaseColor,
    this.highlightColor = _defaultHighlightColor,
  });

  /// Color painted outside the band. Fully transparent by default, which
  /// leaves the child untouched.
  final Color baseColor;

  /// Color of the band.
  final Color highlightColor;

  @override
  State<Shimmer> createState() => ShimmerState();
}

class ShimmerState extends AnimateDoBaseState<Shimmer> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  /// Gradient for the current tick: the band travels from fully left of the
  /// child (`0`) to fully right of it (`1`).
  @visibleForTesting
  LinearGradient get gradient => LinearGradient(
        begin: const Alignment(-1, -0.3),
        end: const Alignment(1, 0.3),
        colors: <Color>[
          widget.baseColor,
          widget.highlightColor,
          widget.baseColor,
        ],
        stops: const <double>[0.35, 0.5, 0.65],
        transform: _SlideGradient(_progress.value * 2 - 1),
      );

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final LinearGradient current = gradient;
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: current.createShader,
      child: child,
    );
  }
}

/// Moves a gradient horizontally by [offset] times the painted width.
class _SlideGradient extends GradientTransform {
  const _SlideGradient(this.offset);

  final double offset;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * offset, 0, 0);

  @override
  bool operator ==(Object other) =>
      other is _SlideGradient && other.offset == offset;

  @override
  int get hashCode => offset.hashCode;
}

extension ShimmerExtension on Widget {
  Widget shimmer({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool infinite = false,
    bool manualTrigger = false,
    Duration loopDelay = Duration.zero,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    AnimateDoLoopCallback? onLoop,
    Color baseColor = _defaultBaseColor,
    Color highlightColor = _defaultHighlightColor,
  }) {
    return Shimmer(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      infinite: infinite,
      manualTrigger: manualTrigger,
      loopDelay: loopDelay,
      controller: controller,
      onFinish: onFinish,
      onLoop: onLoop,
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: this,
    );
  }
}
