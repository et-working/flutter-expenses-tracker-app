import 'package:expense_tracker_app/routes/routes.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:expense_tracker_app/shared/widgets/custom_action_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomLinearCard extends StatelessWidget {
  const CustomLinearCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomActionCard(
            title: 'Add Expense',
            icon: Icons.add_circle,
            color: ColorConstants.success,
            onTap: () => Get.toNamed(Routes.ADD_EXPENSE),
          ),
        ),
        SizedBoxConstants.w10,
        SizedBoxConstants.w10,
        Expanded(
          child: CustomActionCard(
            title: 'Categories',
            icon: Icons.category,
            color: ColorConstants.warning,
            onTap: () => AppHelpers.showInfo('Category feature coming soon!'),
          ),
        ),
      ],
    );
  }
}
