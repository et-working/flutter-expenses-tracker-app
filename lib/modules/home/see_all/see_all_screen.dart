import 'package:expense_tracker_app/models/expenses_model.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class SeeAllScreen extends StatelessWidget {
  const SeeAllScreen({required this.expenses, super.key});
  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Expenses"),
        backgroundColor: ColorConstants.primary,
        foregroundColor: ColorConstants.white,
      ),
      body: expenses.isEmpty
          ? CustomEmptyList(
              icon: Icons.receipt_long_outlined,
              title: 'No expenses yet',
              desc: 'Start tracking your expenses by adding your first expense',
            )
          : AllExpensesListTile(expenses: expenses),
    );
  }
}
