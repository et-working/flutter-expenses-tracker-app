import 'package:expense_tracker_app/models/models.dart';
import 'package:expense_tracker_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';

class AddExpenseController extends GetxController {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController titleController;
  late final TextEditingController amountController;
  late final TextEditingController descriptionController;

  var selectedCategory = ''.obs;

  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxBool isLoading = false.obs;

  // Current expense being edited
  Expense? currentExpense;

  late final HomeController homeController;

  @override
  void onInit() {
    super.onInit();

    titleController = TextEditingController();
    amountController = TextEditingController();
    descriptionController = TextEditingController();
    homeController = Get.find<HomeController>();
    _initializeFromArguments();
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  void _initializeFromArguments() {
    final arguments = Get.arguments;

    if (arguments != null) {
      // Editing existing expense
      if (arguments is Expense) {
        currentExpense = arguments;
        _populateFormFromExpense(currentExpense!);
      } else if (arguments is Map<String, dynamic>) {
        final quickCategory = arguments['quickCategory'] as String?;
        if (quickCategory != null) {
          selectedCategory.value = quickCategory;
        }
      }
    }
  }

  void _populateFormFromExpense(Expense expense) {
    titleController.text = expense.title;
    amountController.text = expense.amount.toString();
    descriptionController.text = expense.description ?? '';
    selectedCategory.value = expense.category;
    selectedDate.value = expense.date;
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  void setDate(DateTime date) {
    selectedDate.value = date;
  }

  Future<void> selectDate(AddExpenseController controller) async {
    final date = await showDatePicker(
      context: Get.context!,
      initialDate: controller.selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      controller.setDate(date);
    }
  }

  Future<void> saveExpense(bool isEditing) async {
    if (formKey.currentState?.validate() ?? false) {
      if (selectedCategory.value.isEmpty) {
        AppHelpers.showError('Please select a category');
        return;
      }

      if (isEditing) {
        await updateExpense();
      } else {
        await addExpense();
      }
    }
  }

  void clearForm() {
    titleController.clear();
    amountController.clear();
    descriptionController.clear();
    selectedCategory.value = '';
    selectedDate.value = DateTime.now();
    currentExpense = null;
  }

  bool _validateForm() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return false;
    }

    if (selectedCategory.value.isEmpty) {
      AppHelpers.showError('Please select a category');
      return false;
    }

    final amount = double.tryParse(amountController.text);
    if (amount == null || amount <= 0) {
      AppHelpers.showError('Please enter a valid amount');
      return false;
    }

    if (amount > AppConstants.maxExpenseAmount) {
      AppHelpers.showError('Amount exceeds maximum limit');
      return false;
    }
    return true;
  }

  Expense _createExpenseFromForm() {
    return Expense(
      id: currentExpense?.id,
      title: titleController.text.trim(),
      amount: double.parse(amountController.text),
      category: selectedCategory.value,
      date: selectedDate.value,
      description: descriptionController.text.trim().isEmpty
          ? null
          : descriptionController.text.trim(),
    );
  }

  Future<void> addExpense() async {
    if (!_validateForm()) return;

    try {
      isLoading.value = true;
      final expense = _createExpenseFromForm();
      await homeController.addExpense(expense);

      clearForm();
      Get.until((route) => Get.currentRoute == Routes.HOME);
    } catch (e) {
      AppHelpers.showError('Failed to add expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateExpense() async {
    if (!_validateForm()) return;
    if (currentExpense == null) return;

    try {
      isLoading.value = true;

      final updatedExpense = _createExpenseFromForm();
      await homeController.updateExpense(updatedExpense);

      Get.until((route) => Get.currentRoute == Routes.HOME);
    } catch (e) {
      AppHelpers.showError('Failed to update expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Only when editing
  Future<void> deleteExpense() async {
    if (currentExpense?.id == null) return;

    try {
      isLoading.value = true;
      await homeController.deleteExpense(currentExpense!.id!);

      Get.back();
    } catch (e) {
      AppHelpers.showError('Failed to delete expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Duplicate expense. create a copy
  void duplicateExpense() {
    if (currentExpense == null) return;

    titleController.text = '${currentExpense!.title} (Copy)';
    amountController.text = currentExpense!.amount.toString();
    descriptionController.text = currentExpense!.description ?? '';
    selectedCategory.value = currentExpense!.category;
    selectedDate.value = DateTime.now();

    // Clear current expense. will be saved as new next time
    currentExpense = null;
  }
}
