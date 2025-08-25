import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryFilterChips extends StatelessWidget {
  const CategoryFilterChips({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: ['All', ...AppConstants.categories].map((category) {
        return Obx(
          () => FilterChip(
            label: Text(category),
            selected: controller.selectedCategory.value == category,
            onSelected: (selected) {
              controller.setSelectedCategory(category);
            },
            selectedColor: category != 'All'
                ? AppConstants.categoryColors[category]?.withOpacity(0.2)
                : Theme.of(context).primaryColor.withOpacity(0.2),
          ),
        );
      }).toList(),
    );
  }
}
