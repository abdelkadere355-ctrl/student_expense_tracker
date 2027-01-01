import 'package:material_ui/material_ui.dart';
import '../models/expense.dart';
import '../widgets/add_expense_sheet.dart';
import '../widgets/empty_state.dart';
import '../widgets/expense_tile.dart';
import '../widgets/summary_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Expense> _expenses = [];

  double get _total => _expenses.fold(0, (sum, e) => sum + e.amount);

  Future<void> _openAddSheet() async {
    final expense = await showModalBottomSheet<Expense>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const AddExpenseSheet(),
    );
    if (expense == null) return;
    setState(() => _expenses.insert(0, expense));
  }

  void _delete(Expense expense) {
    setState(() => _expenses.remove(expense));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Expenses')),
      body: Column(
        children: [
          SummaryCard(total: _total, count: _expenses.length),
          Expanded(
            child: _expenses.isEmpty
                ? const EmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: _expenses.length,
                    itemBuilder: (_, i) => ExpenseTile(
                      key: ObjectKey(_expenses[i]),
                      expense: _expenses[i],
                      onDelete: () => _delete(_expenses[i]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddSheet,
        icon: const Icon(Icons.add),
        label: const Text('Add expense'),
      ),
    );
  }
}
