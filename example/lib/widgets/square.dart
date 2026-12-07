import 'package:material_ui/material_ui.dart';

/// Simple colored box used as the animated child in every example.
class Square extends StatelessWidget {
  const Square({super.key, this.size = 50, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
