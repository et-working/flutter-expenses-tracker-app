import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSubmitButton extends StatelessWidget {
  const CustomSubmitButton({
    required this.controller,
    required this.isEditing,
    required this.updateText,
    required this.addText,
    super.key,
  });
  final AddExpenseController controller;
  final bool isEditing;
  final String updateText;
  final String addText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Obx(
        () => ElevatedButton.icon(
          onPressed: controller.isLoading.value
              ? null
              : () => controller.saveExpense(isEditing),
          icon: controller.isLoading.value
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorConstants.white,
                    ),
                  ),
                )
              : Icon(isEditing ? Icons.save : Icons.add),
          label: Text(
            controller.isLoading.value
                ? 'Saving...'
                : isEditing
                ? updateText
                : addText,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorConstants.primary,
            foregroundColor: ColorConstants.white,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}
