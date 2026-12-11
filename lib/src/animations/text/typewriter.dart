import 'package:flutter/widgets.dart';

import '../../types/animate_do_base.dart';
import '../../types/animate_do_typedefs.dart';

const Duration _defaultDuration = Duration(milliseconds: 1500);
const Curve _defaultCurve = Curves.linear;
const String _defaultCursor = '';

/// Types the text of its [child] one character at a time.
///
/// [child] must be a [Text] built with a plain string (`Text('...')`); its
/// style, alignment and other properties are kept. The characters that are
/// not typed yet are laid out but painted transparent, so the widget keeps
/// its final size and line breaks for the whole animation.
class Typewriter extends AnimateDoBaseWidget {
  Typewriter({
    super.key,
    required Text super.child,
    super.duration = _defaultDuration,
    super.delay,
    super.curve = _defaultCurve,
    super.animate,
    super.manualTrigger,
    super.controller,
    super.onFinish,
    this.cursor = _defaultCursor,
  }) : assert(
          child.data != null,
          'Typewriter needs a Text built with a String, not Text.rich',
        );

  /// Appended after the typed characters while the animation runs, e.g.
  /// `'|'` or `'▌'`. Empty (no cursor) by default.
  final String cursor;

  @override
  State<Typewriter> createState() => TypewriterState();
}

class TypewriterState extends AnimateDoBaseState<Typewriter> {
  late Animation<double> _progress;

  @override
  void createTweens() {
    _progress = curvedAnimation(widget.curve);
  }

  @override
  Widget buildAnimatedChild(BuildContext context, Widget child) {
    final Text text = child as Text;
    final Characters characters = text.data!.characters;
    final int typed = (characters.length * _progress.value.clamp(0.0, 1.0))
        .round();
    final bool showCursor = widget.cursor.isNotEmpty &&
        _progress.value > 0 &&
        typed < characters.length;

    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          TextSpan(text: characters.take(typed).toString()),
          if (showCursor) TextSpan(text: widget.cursor),
          TextSpan(
            text: characters.skip(typed).toString(),
            style: const TextStyle(color: Color(0x00000000)),
          ),
        ],
      ),
      key: text.key,
      style: text.style,
      strutStyle: text.strutStyle,
      textAlign: text.textAlign,
      textDirection: text.textDirection,
      locale: text.locale,
      softWrap: text.softWrap,
      overflow: text.overflow,
      textScaler: text.textScaler,
      maxLines: text.maxLines,
      semanticsLabel: text.semanticsLabel ?? text.data,
      textWidthBasis: text.textWidthBasis,
      textHeightBehavior: text.textHeightBehavior,
      selectionColor: text.selectionColor,
    );
  }
}

extension TypewriterExtension on Text {
  Widget typewriter({
    Key? key,
    Duration duration = _defaultDuration,
    Duration delay = Duration.zero,
    Curve curve = _defaultCurve,
    bool animate = true,
    bool manualTrigger = false,
    AnimateDoControllerCallback? controller,
    AnimateDoFinishCallback? onFinish,
    String cursor = _defaultCursor,
  }) {
    return Typewriter(
      key: key,
      duration: duration,
      delay: delay,
      curve: curve,
      animate: animate,
      manualTrigger: manualTrigger,
      controller: controller,
      onFinish: onFinish,
      cursor: cursor,
      child: this,
    );
  }
}
