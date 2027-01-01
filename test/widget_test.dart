import 'package:flutter_test/flutter_test.dart';
import 'package:student_expense_tracker/main.dart';

void main() {
  testWidgets('shows empty state on start', (tester) async {
    await tester.pumpWidget(const ExpenseApp());
    expect(find.textContaining('No expenses yet'), findsOneWidget);
  });
}
