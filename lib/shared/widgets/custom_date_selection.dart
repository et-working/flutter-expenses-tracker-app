import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDateSelection extends StatelessWidget {
  const CustomDateSelection({required this.controller, super.key});
  final AddExpenseController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        SizedBoxConstants.h12,
        Obx(
          () => InkWell(
            onTap: () => controller.selectDate(controller),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: ColorConstants.greyShade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: ColorConstants.primary),
                  SizedBoxConstants.w10,
                  Text(
                    AppHelpers.formatDate(controller.selectedDate.value),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_drop_down,
                    color: ColorConstants.greyShade600,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
