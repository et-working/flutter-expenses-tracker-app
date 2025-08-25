import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/routes/routes.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecentExpensesListTile extends StatelessWidget {
  const RecentExpensesListTile({required this.expenses, super.key});
  final List<dynamic> expenses;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.greyOpacity1,
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: expenses.asMap().entries.map((entry) {
          final index = entry.key;
          final expense = entry.value;
          return Column(
            children: [
              CustomListItem(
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
                    onEdit: () =>
                        Get.toNamed(Routes.ADD_EXPENSE, arguments: expense),
                    onDelete: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => CustomAlertDialog(
                          title: 'Delete Expense',
                          desc:
                              "Are you sure you want to delete '${expense.title}'?",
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
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
