import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomSilverAppBar(title: 'Expense Tracker'),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _statsCard(homeController),
                SizedBoxConstants.h25,
                CustomLinearCard(),
                SizedBoxConstants.h25,
                CustomSubtitleHeader(
                  title: 'Recent Expenses',
                  icon: const Icon(Icons.filter_list),
                  iconOnPressed: () => Get.bottomSheet(
                    FilterBottomSheet(controller: homeController),
                    isScrollControlled: true,
                  ),
                  seeAllOnPressed: () => Get.to(
                    () => SeeAllScreen(expenses: homeController.expenses),
                  ),
                ),
                SizedBoxConstants.h16,
                _recentExpenses(homeController),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsCard(HomeController controller) {
    //calculation
    return Obx(() {
      final totalExpenses = controller.expenses.fold<double>(
        0.0,
        (sum, expense) => sum + expense.amount,
      );
      final monthlyExpenses = controller.expenses
          .where((e) => e.date.month == DateTime.now().month)
          .fold<double>(0.0, (sum, expense) => sum + expense.amount);
      final expenseCount = controller.expenses.length;

      return StatisticsCard(
        totalExpenses: totalExpenses,
        monthlyExpenses: monthlyExpenses,
        expenseCount: expenseCount,
      );
    });
  }

  Widget _recentExpenses(HomeController controller) {
    //show 5 data only
    return Obx(() {
      final recentExpenses = controller.expenses.take(5).toList();
      if (recentExpenses.isEmpty) {
        return CustomEmptyList(
          icon: Icons.receipt_long_outlined,
          title: 'No expenses yet',
          desc: 'Start tracking your expenses by adding your first expense',
        );
      }
      return RecentExpensesListTile(expenses: recentExpenses);
    });
  }
}
