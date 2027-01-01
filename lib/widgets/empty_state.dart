import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('No expenses yet.\nTap "Add expense" to start.',
          textAlign: TextAlign.center),
    );
  }
}
