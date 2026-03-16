import 'package:expense_tracker/model/expense_model.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    required this.registeredExpenses,
    required this.onRemoveExpense,
    super.key,
  });
  final void Function(Expense expense) onRemoveExpense;
  final List<Expense> registeredExpenses;
  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    return ListView.builder(
      itemCount: registeredExpenses.length,
      itemBuilder: (context, index) => Dismissible(
        background: Container(
          color: isDarkMode ? Colors.red.shade900 : Colors.red.shade700,
          margin: EdgeInsets.symmetric(
            horizontal: Theme.of(context).cardTheme.margin!.horizontal,
          ),
        ),
        key: ValueKey(registeredExpenses[index]),
        onDismissed: (direction) {
          onRemoveExpense(registeredExpenses[index]);
        },
        child: ExpensesListItem(eachExpense: registeredExpenses[index]),
      ),
    );
  }
}
