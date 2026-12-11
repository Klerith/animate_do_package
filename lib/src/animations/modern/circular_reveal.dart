import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 700);
const Curve _defaultCurve = Curves.easeInOut;
const Alignment _defaultCenter = Alignment.center;

/// Reveals the [child] through a circle that grows from [center] until it
/// covers the whole widget. The layout size never changes.
class CircularReveal extends AnimateDoBaseWidget {
  const CircularReveal({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.center = _defaultCenter,
  });

  /// Point the circle grows from, relative to the child's bounds.
  final Alignment center;

  @override
  State<CircularReveal> createState() => CircularRevealState();
}

class CircularRevealState extends AnimateDoBaseState<CircularReveal> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return ClipPath(
      clipper: _CircleClipper(_progress.value, widget.center),
      child: child,
    );
  }
}

class _CircleClipper extends CustomClipper<Path> {
  const _CircleClipper(this.progress, this.center);

  final double progress;
  final Alignment center;

  @override
  Path getClip(Size size) {
    final Offset origin = center.alongSize(size);
    // Distance to the farthest corner, so the circle ends covering it all.
    final double maxRadius = <Offset>[
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((Offset corner) => (corner - origin).distance).reduce(math.max);
    final double radius = maxRadius * progress.clamp(0.0, 1.0);
    return Path()..addOval(Rect.fromCircle(center: origin, radius: radius));
  }

  @override
  bool shouldReclip(_CircleClipper oldClipper) =>
      oldClipper.progress != progress || oldClipper.center != center;
}

extension CircularRevealExtension on Widget {
  Widget circularReveal({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    Alignment center = _defaultCenter,
  }) {
    return CircularReveal(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      center: center,
      child: this,
    );
  }
}
