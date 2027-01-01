import 'package:material_ui/material_ui.dart';
import '../models/expense.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.expense, required this.onDelete});

  final Expense expense;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final d = expense.date;
    return Dismissible(
      key: ObjectKey(expense),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: expense.category.color,
          child: Icon(expense.category.icon, color: Colors.white),
        ),
        title: Text(expense.title),
        subtitle: Text(
          '${expense.category.label}, ${d.day}/${d.month}/${d.year}',
        ),
        trailing: Text(
          '${expense.amount.toStringAsFixed(2)} EGP',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
