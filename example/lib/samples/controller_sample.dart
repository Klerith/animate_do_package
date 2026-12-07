import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// With `manualTrigger: true` the animation never starts on its own: grab
/// the [AnimationController] through the `controller` callback and drive it.
class ControllerSample extends StatefulWidget {
  const ControllerSample({super.key});

  @override
  State<ControllerSample> createState() => _ControllerSampleState();
}

class _ControllerSampleState extends State<ControllerSample> {
  late AnimationController _bounce;
  late AnimationController _flip;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manual trigger')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Bounce(
                  manualTrigger: true,
                  controller: (AnimationController c) => _bounce = c,
                  child: const Square(),
                ),
                const Square().flipInY(
                  manualTrigger: true,
                  controller: (AnimationController c) => _flip = c,
                ),
              ],
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: <Widget>[
                FilledButton(
                  onPressed: () => _bounce.forward(from: 0),
                  child: const Text('Bounce'),
                ),
                FilledButton(
                  onPressed: () => _flip.forward(),
                  child: const Text('Flip forward'),
                ),
                OutlinedButton(
                  onPressed: () => _flip.reverse(),
                  child: const Text('Flip reverse'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
