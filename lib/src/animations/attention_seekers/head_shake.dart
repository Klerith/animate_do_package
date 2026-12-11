import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1000);
const Curve _defaultCurve = Curves.easeInOut;

/// Shakes the [child] like a head saying "no": small horizontal moves
/// combined with a turn around the Y axis, during the first half of the
/// timeline. Mimics the `headShake` animation from Animate.css.
class HeadShake extends AnimateDoBaseWidget {
  const HeadShake({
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
  });

  @override
  State<HeadShake> createState() => HeadShakeState();
}

class HeadShakeState extends AnimateDoBaseState<HeadShake> {
  late Animation<double> _translate;
  late Animation<double> _rotation;

  static TweenSequence<double> _keyframes(List<double> values) {
    // Keyframes at 0, 6.5, 18.5, 31.5, 43.5 and 50 percent, then rest.
    const List<double> weights = <double>[6.5, 12, 13, 12, 6.5];
    return TweenSequence<double>(<TweenSequenceItem<double>>[
      for (int i = 0; i < weights.length; i++)
        TweenSequenceItem(
          tween: Tween(begin: values[i], end: values[i + 1]),
          weight: weights[i],
        ),
      TweenSequenceItem(tween: ConstantTween(0), weight: 50),
    ]);
  }

  @override
  void createTweens() {
    final CurvedAnimation curved = curvedAnimation(widget.curve);
    _translate = _keyframes(<double>[0, -6, 5, -3, 2, 0]).animate(curved);
    // 0, -9deg, 7deg, -5deg, 3deg, 0
    _rotation = _keyframes(
      <double>[0, -0.157080, 0.122173, -0.087266, 0.052360, 0],
    ).animate(curved);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.translationValues(_translate.value, 0, 0)
        ..rotateY(_rotation.value),
      child: child,
    );
  }
}

extension HeadShakeExtension on Widget {
  Widget headShake({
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
  }) {
    return HeadShake(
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
      child: this,
    );
  }
}
