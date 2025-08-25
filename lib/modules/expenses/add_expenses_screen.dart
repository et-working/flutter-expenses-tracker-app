import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExpensesScreen extends StatelessWidget {
  const AddExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddExpenseController controller = Get.find();
    final bool isEditing = Get.arguments != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Expense' : 'Add Expense'),
        backgroundColor: ColorConstants.primary,
        foregroundColor: ColorConstants.white,
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => Get.dialog(
                CustomAlertDialog(
                  controller: controller,
                  title: 'Delete Expenses',
                  desc: 'Are you sure you want to delete this expense?',
                  deleteOnPressed: () {
                    Get.back();
                    controller.deleteExpense();
                  },
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount Section
              AmountSectionCard(controller: controller),
              SizedBoxConstants.h20,
              // Title Section
              TitleSection(controller: controller),
              SizedBoxConstants.h20,
              // Category Section
              CategoryDropdownList(controller: controller),
              SizedBoxConstants.h20,
              // Date Section
              CustomDateSelection(controller: controller),
              SizedBoxConstants.h20,
              // Description Section
              CustomDescriptionTextBox(
                controller: controller,
                hintText: 'Add a note about the expenses...',
              ),
              SizedBoxConstants.h25,
              // Save Button
              CustomSubmitButton(
                controller: controller,
                isEditing: isEditing,
                updateText: 'Update Expenses',
                addText: 'Add Expenses',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
