import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);

/// Pops the [child] out of its bottom edge, growing from 10% while it wobbles
/// left and right, mimicking the `jackInTheBox` animation from Animate.css.
class JackInTheBox extends AnimateDoBaseWidget {
  const JackInTheBox({
    super.key,
    required super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
  });

  @override
  State<JackInTheBox> createState() => JackInTheBoxState();
}

class JackInTheBoxState extends AnimateDoBaseState<JackInTheBox> {
  late Animation<double> _scale;
  late Animation<double> _rotation;
  late Animation<double> _opacity;

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);

    _scale = Tween<double>(begin: 0.1, end: 1).animate(curved);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
    _rotation = TweenSequence<double>(<TweenSequenceItem<double>>[
      // 30deg -> -10deg -> 3deg -> 0
      TweenSequenceItem(tween: Tween(begin: 0.523599, end: -0.174533), weight: 50),
      TweenSequenceItem(tween: Tween(begin: -0.174533, end: 0.052360), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.052360, end: 0.0), weight: 30),
    ]).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform(
      alignment: Alignment.bottomCenter,
      transform: Matrix4.rotationZ(_rotation.value)
        ..multiply(Matrix4.diagonal3Values(_scale.value, _scale.value, 1)),
      child: FadeTransition(opacity: _opacity, child: child),
    );
  }
}

extension JackInTheBoxExtension on Widget {
  Widget jackInTheBox({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = Curves.easeOut,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
  }) {
    return JackInTheBox(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      child: this,
    );
  }
}
