import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';

import '../model/expense_model.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _Expenses();
  }
}

class _Expenses extends State<Expenses> {
  final List<Expense> _registeredExpense = [];

  void _openAddExpenseOverlay(BuildContext context) {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (ctx) {
        return NewExpense(onAddExpense: _addExpense);
      },
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      _registeredExpense.add(expense);
    });
    _saveExpensesToLocalStorage();
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = _registeredExpense.indexOf(expense);
    final expenseTitle = expense.title;
    setState(() {
      _registeredExpense.remove(expense);
    });
    _saveExpensesToLocalStorage();
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 4),
        content: Text("Expense '$expenseTitle' has been removed."),
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              _registeredExpense.insert(expenseIndex, expense);
            });
            _saveExpensesToLocalStorage();
          },
        ),
      ),
    );
  }

  void _saveExpensesToLocalStorage() {
    final box = Hive.box('expensesBox');
    final data = _registeredExpense.map((e) => e.toMap()).toList();
    box.put('expenseList', data);
  }

  void _loadExpensesFromLocalStorage() {
    final box = Hive.box('expensesBox');
    final data = box.get('expenseList', defaultValue: []);
    final loaded = (data as List)
        .map((e) => Expense.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    setState(() {
      _registeredExpense.addAll(loaded);
    });
  }

  @override
  void initState() {
    super.initState();
    _loadExpensesFromLocalStorage();
  }

  @override
  Widget build(BuildContext context) {
    var widthOfScreen = MediaQuery.of(context).size.width;
    var heightOfScreen = MediaQuery.of(context).size.height;
    Widget mainContent = Center(
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.all(26),
        child: Text(
          "No expenses recorded yet. Tap '+' to add one.",
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(fontSize: 24, fontWeight: FontWeight.w500),
        ),
      ),
    );
    if (_registeredExpense.isNotEmpty) {
      mainContent = ExpensesList(
        registeredExpenses: _registeredExpense,
        onRemoveExpense: _removeExpense,
      );
    }
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              _openAddExpenseOverlay(context);
            },
            icon: Icon(Icons.add, size: 28),
          ),
        ],
        title: Text('Expense Tracker'),
      ),
      body: widthOfScreen > heightOfScreen
          ? Row(
              children: [
                SizedBox(width: 32),
                Expanded(child: Chart(expenses: _registeredExpense)),
                Expanded(child: mainContent),
              ],
            )
          : Column(
              children: [
                Chart(expenses: _registeredExpense),
                Expanded(child: mainContent),
              ],
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _openAddExpenseOverlay(context);
        },
        tooltip: 'Add New Expense',
        child: const Icon(Icons.add),
      ),
    );
  }
}
