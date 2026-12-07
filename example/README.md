# animate_do example

Gallery and samples for [animate_do](https://pub.dev/packages/animate_do).

- **Gallery**: every animation in the package, grouped by category. Tap a tile
  to replay it, or use the replay button in the app bar to replay all of them.
- **Samples**: focused screens for the most common use cases:
  - Basic usage: class syntax vs extension syntax.
  - Toggle with `animate`.
  - Manual trigger with the `AnimationController`.
  - `onFinish` + staggered `delay`.
  - `infinite` + `loopDelay` + `onLoop`, changed while running.

## Run

```bash
cd example
flutter run            # any device
flutter run -d chrome  # web
```

The example uses the standalone `material_ui` package, so it needs
Flutter 3.47+. The `animate_do` package itself supports Flutter 3.35+.

## README GIFs

Every GIF in the package README is recorded from this app by
`tool/readme_gifs/record_test.dart`: it pumps the real widgets frame by frame
with a fake clock (deterministic output) and `make_gifs.sh` encodes the frames
with ffmpeg into `../screenshots/readme/`.

```bash
tool/readme_gifs/make_gifs.sh            # record and encode every GIF
tool/readme_gifs/make_gifs.sh toggle     # re-encode only some of them
```
