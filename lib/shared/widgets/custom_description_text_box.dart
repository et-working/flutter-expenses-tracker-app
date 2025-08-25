import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class CustomDescriptionTextBox extends StatelessWidget {
  const CustomDescriptionTextBox({
    required this.controller,
    required this.hintText,
    super.key,
  });
  final AddExpenseController controller;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description (Optional)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        SizedBoxConstants.h12,
        TextFormField(
          controller: controller.descriptionController,
          decoration: InputDecoration(
            hintText: hintText.isEmpty ? '-' : hintText,
            prefixIcon: const Icon(Icons.note),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: ColorConstants.primary,
                width: 2,
              ),
            ),
          ),
          maxLines: 3,
          maxLength: AppConstants.maxDescriptionLength,
        ),
      ],
    );
  }
}
