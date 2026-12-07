import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// Attention seekers accept `infinite`, `loopDelay` and `onLoop`. Every
/// parameter can be changed while the animation is running.
class LoopSample extends StatefulWidget {
  const LoopSample({super.key});

  @override
  State<LoopSample> createState() => _LoopSampleState();
}

class _LoopSampleState extends State<LoopSample> {
  bool _infinite = true;
  double _loopDelayMs = 500;
  int _loops = 0;

  @override
  Widget build(BuildContext context) {
    final Duration loopDelay = Duration(milliseconds: _loopDelayMs.round());
    return Scaffold(
      appBar: AppBar(title: const Text('infinite + loopDelay')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  HeartBeat(
                    infinite: _infinite,
                    loopDelay: loopDelay,
                    onLoop: () => setState(() => _loops++),
                    child: const Square(),
                  ),
                  const Square().swing(
                    infinite: _infinite,
                    loopDelay: loopDelay,
                  ),
                  Spin(infinite: _infinite, child: const Square()),
                ],
              ),
              const SizedBox(height: 40),
              Text('onLoop calls: $_loops'),
              SwitchListTile(
                title: const Text('infinite'),
                value: _infinite,
                onChanged: (bool v) => setState(() => _infinite = v),
              ),
              ListTile(
                title: Text('loopDelay: ${loopDelay.inMilliseconds} ms'),
                subtitle: Slider(
                  max: 2000,
                  divisions: 20,
                  value: _loopDelayMs,
                  onChanged: (double v) => setState(() => _loopDelayMs = v),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
