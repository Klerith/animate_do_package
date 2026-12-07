import 'dart:async';

import 'package:flutter/widgets.dart';

import 'animate_do_reset_marker.dart';
import 'animate_do_types.dart';
import 'animate_do_typedefs.dart';

/// Provides the shared animation lifecycle used by every `animate_do` widget.
///
/// Concrete state classes are expected to:
/// - Mix [SingleTickerProviderStateMixin] (or another `Ticker` provider).
/// - Initialize [controller] in `initState` BEFORE calling [configAnimation].
/// - Call [updateAnimation] from `didUpdateWidget` with the new widget
///   configuration.
/// - Call [disposeAnimation] from their `dispose` override (the base state
///   in `animate_do_base.dart` already does this).
mixin AnimateDoState {
  late AnimationController controller;

  /// `true` after `dispose` has been called. Used to drop async callbacks
  /// (delay timers, loop timers) that resolve after the widget is gone.
  bool disposed = false;

  /// Tracks whether the animation has played at least once. Used to decide if
  /// a "reset" should be performed when `animate` toggles back to `false` on
  /// animations marked with [ResetOnReverseAnimation].
  bool isFirstTime = true;

  /// `true` while waiting between loop iterations (the `loopDelay` pause).
  bool _loopTimerActive = false;

  /// Pending start timer (for `delay` and `loopDelay`). Cancelled in
  /// [disposeAnimation] to avoid late callbacks firing on a disposed state.
  Timer? _delayTimer;
  Timer? _loopDelayTimer;

  // Current configuration. Kept in sync with the widget through
  // [updateAnimation] so that timers and status listeners always read the
  // latest values (and the latest callbacks) instead of the ones captured
  // in `initState`.
  Duration _delay = Duration.zero;
  bool _animate = true;
  bool _manualTrigger = false;
  bool _infinite = false;
  Duration _loopDelay = Duration.zero;
  AnimateDoFinishCallback? _onFinish;
  AnimateDoLoopCallback? _onLoop;

  bool get _hasLoopDelay => _infinite && _loopDelay > Duration.zero;

  /// Wires up status listeners and triggers the animation, unless
  /// [manualTrigger] is `true`. Should be called once from `initState`.
  void configAnimation({
    required Duration delay,
    required bool animate,
    required bool manualTrigger,
    required bool infinite,
    Duration loopDelay = Duration.zero,
    AnimateDoFinishCallback? onFinish,
    AnimateDoLoopCallback? onLoop,
    AnimateDoControllerCallback? controllerCallback,
  }) {
    _delay = delay;
    _animate = animate;
    _manualTrigger = manualTrigger;
    _infinite = infinite;
    _loopDelay = loopDelay;
    _onFinish = onFinish;
    _onLoop = onLoop;

    controller.addStatusListener(_handleStatus);

    controllerCallback?.call(controller);

    if (!manualTrigger && animate) {
      _scheduleStart();
    }
  }

  /// Applies a new widget configuration. Should be called from
  /// `didUpdateWidget` every time the widget is rebuilt.
  ///
  /// - Callbacks ([onFinish], [onLoop]) are always replaced, so the latest
  ///   closures are the ones invoked.
  /// - Toggling [animate] plays / reverses / resets the animation.
  /// - Changing [delay] while the initial start is still pending restarts
  ///   the wait with the new value.
  /// - Changing [infinite] or [loopDelay] while running adapts the loop
  ///   without restarting the current cycle.
  void updateAnimation({
    required Duration delay,
    required bool animate,
    required bool manualTrigger,
    required bool infinite,
    Duration loopDelay = Duration.zero,
    AnimateDoFinishCallback? onFinish,
    AnimateDoLoopCallback? onLoop,
  }) {
    final bool animateChanged = animate != _animate;
    final bool delayChanged = delay != _delay;
    final bool loopChanged = infinite != _infinite || loopDelay != _loopDelay;

    _delay = delay;
    _animate = animate;
    _manualTrigger = manualTrigger;
    _infinite = infinite;
    _loopDelay = loopDelay;
    _onFinish = onFinish;
    _onLoop = onLoop;

    if (disposed) return;

    if (animateChanged) {
      _handleAnimateChange();
      return;
    }

    // Nothing is auto-playing: the consumer drives the controller.
    if (!animate || manualTrigger) return;

    final bool startPending = _delayTimer?.isActive ?? false;
    if (startPending) {
      // `_start` reads the current loop config, so only the delay matters.
      if (delayChanged) _scheduleStart();
      return;
    }

    if (loopChanged) _applyLoopChange();
  }

  /// Cancels any pending start/loop timers. Called from the base state's
  /// `dispose`.
  void disposeAnimation() {
    disposed = true;
    _delayTimer?.cancel();
    _loopDelayTimer?.cancel();
  }

  void _handleStatus(AnimationStatus status) {
    if (disposed) return;
    if (status == AnimationStatus.completed) {
      _onFinish?.call(AnimateDoDirection.forward);
      if (_hasLoopDelay) _scheduleNextLoop();
    } else if (status == AnimationStatus.dismissed) {
      _onFinish?.call(AnimateDoDirection.backward);
    }
  }

  void _scheduleNextLoop() {
    _loopTimerActive = true;
    _onLoop?.call();
    _loopDelayTimer?.cancel();
    _loopDelayTimer = Timer(_loopDelay, () {
      _loopTimerActive = false;
      if (disposed) return;
      controller.forward(from: 0);
    });
  }

  void _cancelLoopPause() {
    _loopTimerActive = false;
    _loopDelayTimer?.cancel();
  }

  void _handleAnimateChange() {
    if (_animate && !_manualTrigger) {
      _scheduleStart();
      return;
    }

    if (!_animate) {
      _delayTimer?.cancel();

      if (_infinite) {
        _cancelLoopPause();
        controller.stop();
        controller.value = 0;
        return;
      }

      if (this is ResetOnReverseAnimation && !isFirstTime) {
        controller.value = 0;
        return;
      }

      controller.animateBack(0);
      isFirstTime = false;
    }
  }

  /// Adapts a running animation to new `infinite` / `loopDelay` values.
  void _applyLoopChange() {
    if (!_infinite) {
      // Stop looping: let the current cycle finish and stay at the end.
      final bool wasPaused = _loopTimerActive;
      _cancelLoopPause();
      if (!wasPaused && controller.isAnimating) controller.forward();
      return;
    }

    if (_loopDelay == Duration.zero) {
      // Seamless loop from wherever the animation currently is.
      _cancelLoopPause();
      controller.repeat();
      return;
    }

    if (_loopTimerActive) {
      // Restart the current pause with the new duration.
      _scheduleNextLoop();
    } else if (controller.isAnimating) {
      // Finish this cycle; the status listener then schedules the pause.
      controller.forward();
    } else {
      controller.forward(from: 0);
    }
  }

  void _scheduleStart() {
    _delayTimer?.cancel();
    if (_delay == Duration.zero) {
      _start();
      return;
    }
    _delayTimer = Timer(_delay, () {
      if (disposed) return;
      _start();
    });
  }

  void _start() {
    isFirstTime = false;
    if (_infinite) {
      if (_loopDelay == Duration.zero) {
        controller.repeat();
      } else if (!_loopTimerActive) {
        controller.forward(from: 0);
      }
      return;
    }
    controller.forward();
  }
}
