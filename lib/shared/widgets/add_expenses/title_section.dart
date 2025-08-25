import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({required this.controller, super.key});
  final AddExpenseController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Title',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        SizedBoxConstants.h12,
        TextFormField(
          controller: controller.titleController,
          decoration: InputDecoration(
            hintText: 'Enter Expense title',
            prefixIcon: const Icon(Icons.title),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: ColorConstants.primary,
                width: 2,
              ),
            ),
          ),
          maxLength: AppConstants.maxTitleLength,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Please enter a title';
            }
            if (value!.length < 2) {
              return 'Title must be at least 2 characters';
            }
            return null;
          },
        ),
      ],
    );
  }
}
