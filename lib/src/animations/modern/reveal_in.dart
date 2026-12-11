import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 700);
const Curve _defaultCurve = Curves.easeInOutCubic;
const AxisDirection _defaultDirection = AxisDirection.right;

/// Reveals the [child] like a curtain being pulled in [direction]: it is
/// clipped from nothing to its full size. The layout size never changes, so
/// surrounding widgets do not move.
class RevealIn extends AnimateDoBaseWidget {
  const RevealIn({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.direction = _defaultDirection,
  });

  /// Direction the visible area grows towards. [AxisDirection.right] (the
  /// default) uncovers the child from its left edge to its right edge.
  final AxisDirection direction;

  @override
  State<RevealIn> createState() => RevealInState();
}

class RevealInState extends AnimateDoBaseState<RevealIn> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return ClipRect(
      clipper: _RevealClipper(_progress.value, widget.direction),
      child: child,
    );
  }
}

class _RevealClipper extends CustomClipper<Rect> {
  const _RevealClipper(this.progress, this.direction);

  final double progress;
  final AxisDirection direction;

  @override
  Rect getClip(Size size) {
    final double t = progress.clamp(0.0, 1.0);
    final double w = size.width * t;
    final double h = size.height * t;
    return switch (direction) {
      AxisDirection.right => Rect.fromLTWH(0, 0, w, size.height),
      AxisDirection.left => Rect.fromLTWH(size.width - w, 0, w, size.height),
      AxisDirection.down => Rect.fromLTWH(0, 0, size.width, h),
      AxisDirection.up => Rect.fromLTWH(0, size.height - h, size.width, h),
    };
  }

  @override
  bool shouldReclip(_RevealClipper oldClipper) =>
      oldClipper.progress != progress || oldClipper.direction != direction;
}

extension RevealInExtension on Widget {
  Widget revealIn({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    AxisDirection direction = _defaultDirection,
  }) {
    return RevealIn(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      direction: direction,
      child: this,
    );
  }
}
