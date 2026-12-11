## [5.4.0] - 51 new animations and staggered lists

### New animations

Every new widget supports both syntaxes (`FadeIn(child: ...)` and
`.fadeIn()`), the common properties and the live gallery.

- **Missing exits from Animate.css**: `SlideOutUp/Down/Left/Right`,
  `BounceOut`, `BounceOutUp/Down/Left/Right`,
  `ZoomOutUp/Down/Left/Right`, `FlipOutX`, `FlipOutY`.
- **Animate.css specials**: `ZoomInUp/Left/Right`,
  `LightSpeedInLeft/Right`, `LightSpeedOutLeft/Right`, `RotateIn` /
  `RotateOut` and their `DownLeft`, `DownRight`, `UpLeft`, `UpRight`
  variants, `RollIn`, `RollOut`, `Hinge`, `JackInTheBox`, `HeadShake`.
- **Modern effects**: `BlurIn`, `BlurOut`, `PuffIn`, `PuffOut`, `Pop`,
  `TiltIn`, `RevealIn` (curtain in any `AxisDirection`), `CircularReveal`
  and `Shimmer` (a band of light over the child's own pixels).
- **Loopable ambient animations**: `Floating`, `Breathe` and `Wave` start
  and end at rest, so they loop seamlessly with `infinite: true`; `Glitch`
  jitters through fixed keyframes.
- **Text**: `Typewriter` types the text of a `Text` child grapheme by
  grapheme, keeping its final size and line breaks. Sugar syntax:
  `Text('...').typewriter()`.

### Utilities

- `List<Widget>.staggered(builder, interval:, initialDelay:)` wraps each
  widget with an increasing delay, to play a list of animations one after
  another in any layout.

### Tests

- Every new animation runs the shared behavior suite
  (`runCommonAnimationTests`) plus keyframe checks. New harness helpers:
  `expectBlur`, `revealedRect`, `revealedPathBounds`, `expectRectClose`.

## [5.3.0] - Runtime updates, live gallery and new documentation

### Bug fixes

- Animation-specific parameters (`from`, `to`, `curve`, `spins`,
  `perspective`, `top` / `left` / ...) are now applied when the parent
  rebuilds the widget with new values. Previously the tweens were only built
  in `initState` and later changes were ignored.
- `onFinish` and `onLoop` always invoke the latest callback passed by the
  parent. Previously the closure captured in `initState` was used forever,
  and a callback added after the first build was never called.
- Changing `infinite`, `loopDelay` or `delay` while the animation is running
  is now honored: turning `infinite` off finishes the current iteration and
  stops, turning it on starts the loop, a new `loopDelay` applies from the
  next pause, and a new `delay` restarts a pending start.
- `Wobble` reads the screen width with `MediaQuery.sizeOf`, so it no longer
  rebuilds on unrelated `MediaQuery` changes (keyboard, padding, ...).

### Performance and internal improvements

- Opacity is animated with `FadeTransition` instead of rebuilding an
  `Opacity` widget on every frame.
- Every `CurvedAnimation` is created through
  `AnimateDoBaseState.curvedAnimation` and disposed when the tweens are
  rebuilt and when the widget is disposed, so rebuilding a parent never
  leaks listeners.
- New test suite for runtime updates (`test/core/runtime_updates_test.dart`):
  parameter and callback changes, `infinite` / `loopDelay` / `delay`
  changes, `CurvedAnimation` disposal and `TickerMode` pausing.

### Documentation

- **Live gallery** with every animation, running in the browser:
  https://klerith.github.io/animate_do_package/
- README rewritten:
  - "How it works" section: the animation lifecycle (`delay`, `animate`,
    `onFinish`, `infinite`, `manualTrigger`) and the three families
    (entrances, exits, attention seekers).
  - Animated GIFs for every animation family and for each feature (two
    syntaxes, `animate` toggle, `onFinish` + staggered delays, loops, manual
    trigger, combining animations), recorded from the example app.
  - Tables per animation with its extension method, default duration and
    specific properties (`from`, `to`, `spins`, `perspective`, ...).
  - Common properties table with defaults, including `loopDelay` and
    `onLoop`.
  - New "Updating at runtime" section describing how each property behaves
    when it changes while the animation runs.
  - Fixed the "chaining" section: nested extension calls run at the same
    time; `delay` is what sequences them.
  - Fixed the animation lists (`Flip` does not exist; `JelloIn`, `BounceIn`,
    `ZoomInDown`, `FlipX` and `FlipY` were missing) and the meaning of `from`
    in `ZoomIn` / `ZoomOut` (the scale reached at the end).
  - Live demo, pub.dev version, likes, points and license badges.

### Example

- `example/` is now a runnable Flutter app (Android, iOS, web, macOS) with:
  - a **gallery** of every animation grouped by category (tap a tile to
    replay it, or replay all of them at once);
  - focused **samples**: class vs extension syntax, `animate` toggle, manual
    trigger with the `AnimationController`, `onFinish` with staggered
    delays, and `infinite` + `loopDelay` loops tunable while running.
- `example/example.dart`: minimal self-contained example, also shown at the
  top of `example/README.md` (the file pub.dev displays in the Example tab).
- The gallery is deployed to GitHub Pages on every push to `master`
  (`.github/workflows/deploy-example.yml`).
- `example/tool/readme_gifs/make_gifs.sh` records the README GIFs from the
  real example widgets with a fake clock (deterministic output) and encodes
  them with ffmpeg. The GIFs are excluded from the pub package through
  `.pubignore`.
- Zero analyzer issues (previously 64 in the old loose example files).
- The example app uses the standalone `material_ui` package and needs
  Flutter 3.47+. The package itself still supports Flutter 3.35+.

## [5.2.0] - Minimum Flutter version raised

### Breaking changes

- Minimum supported versions raised to Flutter `3.35.0` and Dart `3.9.0`.
  `Tada` and `Wobble` use `Matrix4.scaleByDouble` / `Matrix4.translateByDouble`,
  which are only available in `vector_math` 2.2.0, shipped with Flutter 3.35.
  Previously the package could be resolved on older Flutter versions and
  failed to compile (#55).

## [5.1.0] - Consistency, robustness and new features

### Bug fixes

- `Bounce`: replaced the fragile floating-point equality check with a
  `TweenSequence`, producing a smoother and more reliable animation.
- `Spin`: unified the default `curve` between the class and the extension to
  `Curves.linear` (the extension previously used a different curve).
- `MoveTo`: the class default for `animate` now matches the extension
  (`true`), aligning with the rest of the package.
- `MoveTo` / `MoveToArc`: negative values for `top`, `bottom`, `left`,
  `right` are now composed as deltas (`right - left`, `bottom - top`),
  giving consistent and predictable behavior. Documentation updated.
- Multiple animation widgets had drifting defaults (`duration`, `curve`,
  `from`, `to`) between the class constructor and its `Widget` extension.
  All defaults are now defined as private `const` variables at the top of
  each animation file and consumed in both places.
- `BounceIn`: unified `duration` and `curve` defaults between the class
  (`750ms` / `easeOutCubic`) and the extension.

### New features

- `FlipX` / `FlipY`: the `perspective` parameter is now actually applied to
  the 3D transform via `Matrix4.setEntry(3, 2, 1 / perspective)`. Added an
  `assert(perspective > 0)` and exposed `perspective` in the `flipX` /
  `flipY` extensions.

### Internal improvements

- `AnimateDoState.handleAnimateChange`: cancel pending initial-delay timers
  when `animate` flips to `false`.
- Stopping an `infinite` animation now resets `controller.value` to `0`,
  preventing widgets from getting stuck mid-animation visually.
- `AnimateDoBaseState.didUpdateWidget`: if the `controller` callback
  reference changes between rebuilds, it is re-invoked with the current
  `AnimationController` so consumers always hold a valid reference.
- Fixed a broken doc-link in `animate_do_typedefs.dart`.

### Tests

- Added widget tests covering: `didUpdateWidget` reactions (duration and
  controller callback changes), `onFinish` firing with
  `AnimateDoDirection.backward`, infinite animations
  (`Spin` + `loopDelay` + `onLoop` + stop/reset), `ResetOnReverseAnimation`
  via `Bounce`, and `MoveTo` geometry (composition and negative values).

## [5.0.0] - Major Release

- Major refactor and simplification of all animation classes
- Performance optimizations across the board
- Reduced package size
- Fixed RubberBand animation
- Various bug fixes

## [4.2.0] - Changes

- Added moveToArc animation
  - upward property added
  - Fixed bug when using upward property on moveToArc
- Fixed animation controller not being disposed when the widget is disposed

## [4.1.1] - New animations

- New animations added
  - MoveTo
  - MoveToArc
- Fixed bug when using the fadeOut animations
  - FadeOut animations will trigger immediately, use animate or manualTrigger to control the animation

### [4.0.1] - New animations

- New animations added

  - BackInDown
  - BackInLeft
  - BackInRight
  - BackInUp
  - BackOutDown
  - BackOutLeft
  - BackOutRight
  - BackOutUp

- Remove accidental print statement

### [4.0.0] - New Api and project structure

- New Api (Sugar Syntax)
- New project structure
- More animations
- More examples
- More documentation
- Previous syntax is still available

### [3.3.10] - New animations

- New animations added
  - BounceIn

### [3.3.9] - New animations

- New animations added
  - Tada
  - Swing (updated animation)
  - Jello
  - Wobble
- Fixed the structure of the attention_seekers folder

#### [3.3.8] - RubberBand and Bounce bug fixed

- Fixed bug when state changes

#### [3.3.7] - RubberBand and Bounce bug fixed

- New animation toggle for RubberBand, HeartBeat and Bounce
- New animation HeartBeat added
- New animation FlipX and FlipY added

#### [3.3.6] - RubberBand and Bounce bug fixed

- New RubberBand animation
- New Bounce animation toggle

#### [3.3.5] - Swing bug fixed

- Fixed swing bug, now it works as expected
- from and to properties added to Pulse animation

#### [3.3.4] - ZoomIn and ZoomOut bug fixed

- Fixed ZoomIn and ZoomOut bug, now it works as expected

#### [3.3.3] - Spin bug fixed

- Fixed spin bug, now it works as expected + less code needed

#### [3.3.2] - PR Merge

- Fixed pulse animation - curve and curveOut added

#### [3.3.1] - On disposed bug fixed

- fixed the issue when you dispose the widget before the animation takes place, was throwing an error.

#### [3.3.0] - New Docs

- curve property added
- ZoomIn and ZoomOut fixed
- dart format .

#### [3.2.0] - New Docs

- onFinish added
- fix delay bug
- reformat code
- AnimateDoState Mixing added
- AnimateDoDirection type added

#### [3.1.2] - New Docs

- Dart format .

#### [3.1.1] - New Docs

- Typo Readme

#### [3.1.0] - Shakes and fixes

- Manual trigger fixed
- ShakeX and ShakeY added
- Other github issues fixed
- More examples added (Check Github repo)

#### [3.0.2] - FadeOuts bug fixed

- Fadeout bug fixed, now it works as expected
- Example #3 added - With controller

#### [3.0.1] - Animate Toggle

- Example #2 added

#### [3.0.0] - Animate Toggle

- Now you can Toggle the animate property
- All the animations can be executed backwards

#### [2.1.0] - Key constructors

- Prefer const
- Key constructors

#### [2.0.0] - Null-safety

- Now Animate_do its a library
- Null-safety checked and passed

#### [2.0.0-dev.1] - Null-safety

- Testing new null-safety version
- Refactored the entire library

#### [1.7.4] - Delay fixed

- Fixed: Calling forward on a disposed widget.
- Fixed: Some animations didn't have delayed.

#### [1.7.2] - Delay fixed

Fixed: Some issue in version 1.7.1 was blocking the delay.

#### [1.7.1] - controller.forward fix

- Bug fixed:
  When you were calling the animation with delay, and you dispose the widget before the animation takes place, was throwing an error because the controller was destroyed, this version fixes that.

#### [1.7.0] - Key added

- Key property added in every widget, now you can access the widget via Key and the AnimationController

#### [1.6.3] - Docs Updated

- Minor update

#### [1.6.2] - ZoomIn / ZoomOut

- Added a **from** property

#### [1.6.1] - Infinite animations can be stopped

- Now Attention Seekers can be stopped (even if they are in infinite mode). You just have to set the animate property from `true` to `false`
- You can use setState, Provider, Bloc, Redux to achieve that
- Delay bug fix with animate property

#### [1.5.1] - Description updated

- Description updated

#### [1.5.0] - Big step forward

- Readme updaded
- New animations
  - ZoomIn
  - Zoomout
  - FadeOut
  - FadeOutDown
  - FadeOutDownBig
  - FadeOutUp
  - FadeOutUpBig
  - FadeOutLeft
  - FadeOutLeftBig
  - FadeOutRight
  - FadeOutRightBig
- New properties added
  - from
  - animate
  - spins
- Smaller package size
- Smoother animations
- More customization

#### [1.2.1] - Readme updated

- Readme updated

#### [1.2.0] - Manual Trigger Added

- Manual Trigger added
  - (optional) bool manualTrigger
    - This option will not fire the animation on load. Forces you to provide the controller callback
  - (optional but mandatory if you use manualTrigger) Function controller
    - This callback, will give you access to the animationController from the selected animation. **See the example at the end of this documentation.**
- Minor fixes

#### [1.0.0] - Release

- Retouched all the animations
- Better FadeIns
- New animations added
  - JelloIn
  - FlipInX
  - FlipInY
  - Spin
  - SpinPerfect
  - Dance
  - Roulette
- Documentation updated

#### [0.2.0] - Delay implemented

- Implemented delay inside all animated widgets
- Big stability improvements
- Documentation updated

#### [0.1.5] - Small optimizations

- Readme updated
- Formatted the main file

#### [0.1.4] - New animations added

- Added the following animations
  - Swing
  - ElasticIn
  - ElasticInDown
  - ElasticInUp
  - ElasticInLeft
  - ElasticInRight

#### [0.1.3] - Example added

Fixing some Kotlin dependencies

#### [0.1.2] - Example added

You can find a simple demo in the "example" folder

#### [0.1.1] - Clean format

Just clean the animate_do main file

#### [0.1.0] - Basic functionality.

Production ready, but I want to add more features soon

- Added the following animations
  - FadeIn
  - FadeInDown
  - FadeInDownBig
  - FadeInUp
  - FadeInUpBig
  - FadeInLeft
  - FadeInLeftBig
  - FadeInRight
  - FadeInRightBig
  - BounceInDown
  - BounceInUp
  - BounceInLeft
  - BounceInRight
  - Bounce ( it could be infinite with a property)
  - Flash ( it could be infinite with a property)
  - Pulse ( it could be infinite with a property)
