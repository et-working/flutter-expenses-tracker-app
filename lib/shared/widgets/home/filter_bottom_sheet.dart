import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({required this.controller, super.key});
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return CustomModalBottomSheet(
      title: "Filter Expenses",
      actions: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              controller.clearFilters();
              Get.back();
            },
            child: const Text("Reset All"),
          ),
        ),
        SizedBoxConstants.w10,
        Expanded(
          child: ElevatedButton(
            onPressed: () => Get.back(),
            child: const Text("Apply Filters"),
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Category',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBoxConstants.h12,
          CategoryFilterChips(controller: controller),
          SizedBoxConstants.h35,
          const Text(
            'Date Range',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBoxConstants.h12,
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => controller.pickStartDate(),
                  icon: const Icon(Icons.calendar_today),
                  label: Obx(
                    () => Text(
                      controller.startDate.value != null
                          ? AppHelpers.formatDateShort(
                              controller.startDate.value!,
                            )
                          : 'Start Date',
                    ),
                  ),
                ),
              ),
              SizedBoxConstants.w10,
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => controller.pickEndDate(),
                  icon: const Icon(Icons.calendar_today),
                  label: Obx(
                    () => Text(
                      controller.endDate.value != null
                          ? AppHelpers.formatDateShort(
                              controller.endDate.value!,
                            )
                          : 'End Date',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
