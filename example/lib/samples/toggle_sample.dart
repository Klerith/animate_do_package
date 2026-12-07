import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// Flipping `animate` plays the animation forward (`true`) or backward
/// (`false`). Attention seekers such as `Swing` snap back to the start
/// instead of playing their keyframes in reverse.
class ToggleSample extends StatefulWidget {
  const ToggleSample({super.key});

  @override
  State<ToggleSample> createState() => _ToggleSampleState();
}

class _ToggleSampleState extends State<ToggleSample> {
  bool _animate = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toggle with animate')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('animate: $_animate'),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                FadeIn(animate: _animate, child: const Square()),
                FadeInUp(animate: _animate, child: const Square()),
                FadeInDown(animate: _animate, child: const Square()),
                const Square().fadeInLeft(animate: _animate),
                Swing(animate: _animate, child: const Square()),
              ],
            ),
            const SizedBox(height: 40),
            FilledButton.icon(
              onPressed: () => setState(() => _animate = !_animate),
              icon: const Icon(Icons.swap_vert),
              label: const Text('Toggle animation'),
            ),
          ],
        ),
      ),
    );
  }
}
