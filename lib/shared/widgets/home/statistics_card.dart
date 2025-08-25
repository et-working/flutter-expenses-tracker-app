import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class StatisticsCard extends StatelessWidget {
  const StatisticsCard({
    required this.totalExpenses,
    required this.monthlyExpenses,
    required this.expenseCount,
    super.key,
  });
  final double totalExpenses;
  final double monthlyExpenses;
  final int expenseCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.greyOpacity3,
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomStatisticsItem(
                  title: 'Total Spent',
                  value: AppHelpers.formatCurrency(totalExpenses),
                  icon: Icons.account_balance_wallet,
                ),
              ),
              Expanded(
                child: CustomStatisticsItem(
                  title: 'This Month',
                  value: AppHelpers.formatCurrency(monthlyExpenses),
                  icon: Icons.calendar_month,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomStatisticsItem(
            title: 'Total Expenses',
            value: '$expenseCount expenses',
            icon: Icons.receipt_long,
          ),
        ],
      ),
    );
  }
}
