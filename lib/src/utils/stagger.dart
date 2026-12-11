import 'package:flutter/widgets.dart';

/// Wraps one item of a staggered list. [delay] grows with the item's
/// position: `initialDelay + index * interval`.
typedef AnimateDoStaggerBuilder = Widget Function(
  Widget child,
  Duration delay,
);

extension AnimateDoStaggerExtension on List<Widget> {
  /// Returns a new list where every widget is wrapped by [builder] with an
  /// increasing delay, so the animations play one after another.
  ///
  /// It does not pick a layout: use the result as the children of a
  /// `Column`, `Row`, `Wrap`, `ListView`, ...
  ///
  /// ```dart
  /// Column(
  ///   children: <Widget>[a, b, c].staggered(
  ///     (Widget child, Duration delay) => FadeInUp(delay: delay, child: child),
  ///   ),
  /// )
  /// ```
  List<Widget> staggered(
    AnimateDoStaggerBuilder builder, {
    Duration interval = const Duration(milliseconds: 100),
    Duration initialDelay = Duration.zero,
  }) {
    return <Widget>[
      for (int i = 0; i < length; i++)
        builder(this[i], initialDelay + interval * i),
    ];
  }
}
