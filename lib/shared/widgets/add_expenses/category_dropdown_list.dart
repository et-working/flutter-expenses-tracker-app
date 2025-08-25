import 'package:expense_tracker_app/modules/expenses/add_expenses.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDropdownList extends StatelessWidget {
  const CategoryDropdownList({required this.controller, super.key});
  final AddExpenseController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CustomDropdownListTile(
        title: 'Category',
        value: controller.selectedCategory.value,
        hintText: 'Select Category',
        itemList: AppConstants.categories.map((category) {
          return DropdownMenuItem<String>(
            value: category,
            child: Row(
              children: [
                Icon(
                  AppConstants.categoryIcons[category],
                  color: AppConstants.categoryColors[category],
                ),
                SizedBoxConstants.w10,
                Text(category),
              ],
            ),
          );
        }).toList(),
        onChangedValue: (value) {
          if (value != null) {
            controller.setCategory(value);
          }
        },
      ),
    );
  }
}
