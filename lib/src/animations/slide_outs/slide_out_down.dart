import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 600);
const double _defaultFrom = 100;

/// Slides the [child] downward from its current position, without changing
/// its opacity. Counterpart of `SlideInDown`.
class SlideOutDown extends AnimateDoBaseWidget {
  const SlideOutDown({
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
  });

  /// Distance (in logical pixels) the child travels.
  final double from;

  @override
  State<SlideOutDown> createState() => SlideOutDownState();
}

class SlideOutDownState extends AnimateDoBaseState<SlideOutDown> {
  late Animation<double> _translate;

  @override
  void createTweens() {
    _translate = Tween<double>(
      begin: 0,
      end: widget.from,
    ).animate(curvedAnimation(widget.curve));
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform.translate(
      offset: Offset(0, _translate.value),
      child: child,
    );
  }
}

extension SlideOutDownExtension on Widget {
  Widget slideOutDown({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    double from = _defaultFrom,
  }) {
    return SlideOutDown(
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
