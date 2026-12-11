import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 400);
const Curve _defaultCurve = Curves.linear;
const double _defaultFrom = 3;

/// Jitters the [child] through a fixed set of diagonal offsets, like a
/// glitchy screen. The keyframes are deterministic, so every run looks the
/// same.
class Glitch extends AnimateDoBaseWidget {
  const Glitch({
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
    this.from = _defaultFrom,
  });

  /// Maximum offset (in logical pixels) on each axis.
  final double from;

  @override
  State<Glitch> createState() => GlitchState();
}

class GlitchState extends AnimateDoBaseState<Glitch> {
  // Unit offsets at 0, 20, 40, 60, 80 and 100 percent.
  static const List<Offset> _keyframes = <Offset>[
    Offset.zero,
    Offset(-1, 1),
    Offset(-1, -1),
    Offset(1, 1),
    Offset(1, -1),
    Offset.zero,
  ];

  late Animation<Offset> _offset;

  @override
  void createTweens() {
    _offset = TweenSequence<Offset>(<TweenSequenceItem<Offset>>[
      for (int i = 0; i < _keyframes.length - 1; i++)
        TweenSequenceItem(
          tween: Tween<Offset>(
            begin: _keyframes[i] * widget.from,
            end: _keyframes[i + 1] * widget.from,
          ),
          weight: 1,
        ),
    ]).animate(curvedAnimation(widget.curve));
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(offset: _offset.value, child: child);
  }
}

extension GlitchExtension on Widget {
  Widget glitch({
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
    double from = _defaultFrom,
  }) {
    return Glitch(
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
      from: from,
      child: this,
    );
  }
}
