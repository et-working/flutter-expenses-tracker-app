import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/routes/routes.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllExpensesListTile extends StatelessWidget {
  const AllExpensesListTile({required this.expenses, super.key});
  final List<dynamic> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: expenses.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final expense = expenses[index];
        return CustomListItem(
          title: expense.title,
          subtitle: expense.category,
          date: AppHelpers.formatDate(expense.date),
          amount: AppHelpers.formatCurrency(expense.amount),
          icon: AppConstants.categoryIcons[expense.category],
          iconBgColor: AppConstants.categoryColors[expense.category]
              ?.withOpacity(0.2),
          iconColor: AppConstants.categoryColors[expense.category],
          onTap: () => Get.bottomSheet(
            DetailsBottomSheet(
              title: expense.title,
              subtitle: expense.category,
              amount: AppHelpers.formatCurrency(expense.amount),
              date: AppHelpers.formatDate(expense.date),
              description: expense.description,
              icon: AppConstants.categoryIcons[expense.category],
              iconBgColor: AppConstants.categoryColors[expense.category]
                  ?.withOpacity(0.2),
              iconColor: AppConstants.categoryColors[expense.category],
              onEdit: () => Get.toNamed(Routes.ADD_EXPENSE, arguments: expense),
              onDelete: () {
                showDialog(
                  context: context,
                  builder: (ctx) => CustomAlertDialog(
                    title: 'Delete Expense',
                    desc: "Are you sure you want to delete '${expense.title}'?",
                    deleteOnPressed: () {
                      final controller = Get.find<HomeController>();
                      controller.deleteExpense(expense.id!);
                    },
                  ),
                );
              },
            ),
          ),
          showDivider: index < expenses.length - 1,
        );
      },
    );
  }
}
