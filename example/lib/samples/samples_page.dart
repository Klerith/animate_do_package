import 'package:material_ui/material_ui.dart';

import 'basic_sample.dart';
import 'controller_sample.dart';
import 'loop_sample.dart';
import 'on_finish_sample.dart';
import 'toggle_sample.dart';

class _Sample {
  const _Sample(this.title, this.subtitle, this.icon, this.page);

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget page;
}

const List<_Sample> _samples = <_Sample>[
  _Sample(
    'Basic usage',
    'Class syntax vs extension syntax',
    Icons.play_arrow,
    BasicSample(),
  ),
  _Sample(
    'Toggle with animate',
    'Play forward / backward from a bool',
    Icons.swap_vert,
    ToggleSample(),
  ),
  _Sample(
    'Manual trigger',
    'Drive the AnimationController yourself',
    Icons.gamepad,
    ControllerSample(),
  ),
  _Sample(
    'onFinish + delay',
    'Stagger animations and react when they end',
    Icons.flag,
    OnFinishSample(),
  ),
  _Sample(
    'infinite + loopDelay',
    'Loops that can be tuned while running',
    Icons.all_inclusive,
    LoopSample(),
  ),
];

/// Lists focused samples for the most common use cases.
class SamplesPage extends StatelessWidget {
  const SamplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Samples')),
      body: ListView(
        children: <Widget>[
          for (final _Sample sample in _samples)
            ListTile(
              leading: Icon(sample.icon),
              title: Text(sample.title),
              subtitle: Text(sample.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => sample.page)),
            ),
        ],
      ),
    );
  }
}
