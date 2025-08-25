import 'package:expense_tracker_app/models/models.dart';
import 'package:expense_tracker_app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:expense_tracker_app/shared/shared.dart';

class HomeController extends GetxController {
  final RxList<Expense> _allExpenses = <Expense>[].obs;
  final RxList<Expense> expenses = <Expense>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);
  final RxBool isLoading = false.obs;
  List<Expense> get allExpenses => _allExpenses;

  @override
  void onInit() {
    super.onInit();
    loadExpenses();

    // Listen when filter changes and then only applyy
    ever(selectedCategory, (_) => _applyFilters());
    ever(startDate, (_) => _applyFilters());
    ever(endDate, (_) => _applyFilters());
  }

  // Load expenses
  Future<void> loadExpenses() async {
    try {
      isLoading.value = true;

      // Load from storage services
      final loadedExpenses = await StorageService.getExpenses();
      _allExpenses.assignAll(loadedExpenses);
      _applyFilters();
    } catch (e) {
      AppHelpers.showError('Failed to load expenses: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Add new expense
  Future<void> addExpense(Expense expense) async {
    try {
      isLoading.value = true;

      // Add to storage services
      final savedExpense = await StorageService.saveExpense(expense);
      _allExpenses.insert(0, savedExpense);
      _applyFilters();

      AppHelpers.showSuccess('Expense added successfully');
    } catch (e) {
      AppHelpers.showError('Failed to add expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Update existing expense
  Future<void> updateExpense(Expense expense) async {
    try {
      isLoading.value = true;

      // Update in storage service
      final updatedExpense = await StorageService.updateExpense(expense);

      // Update in local list
      final index = _allExpenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _allExpenses[index] = updatedExpense;
        _applyFilters();
      }

      AppHelpers.showSuccess('Expense updated successfully');
    } catch (e) {
      AppHelpers.showError('Failed to update expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      isLoading.value = true;

      // Delete from storage service
      await StorageService.deleteExpense(expenseId);

      // Remove from local list
      _allExpenses.removeWhere((expense) => expense.id == expenseId);
      _applyFilters();
    } catch (e) {
      AppHelpers.showError('Failed to delete expense: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  // Filter methods
  void setSelectedCategory(String category) {
    selectedCategory.value = category;
  }

  void setDateRange(DateTime? start, DateTime? end) {
    startDate.value = start;
    endDate.value = end;
  }

  void clearFilters() {
    selectedCategory.value = 'All';
    startDate.value = null;
    endDate.value = null;
  }

  // Apply filters to recent expenses list
  void _applyFilters() {
    List<Expense> filteredExpenses = List.from(_allExpenses);

    // Filter by category
    if (selectedCategory.value != 'All') {
      filteredExpenses = filteredExpenses
          .where((expense) => expense.category == selectedCategory.value)
          .toList();
    }

    // Filter by date range
    if (startDate.value != null) {
      filteredExpenses = filteredExpenses
          .where(
            (expense) =>
                expense.date.isAfter(startDate.value!) ||
                expense.date.isAtSameMomentAs(startDate.value!),
          )
          .toList();
    }

    if (endDate.value != null) {
      final endOfDay = endDate.value!.add(
        const Duration(days: 1),
      ); //add 1day to check isBefore(nextDay).
      filteredExpenses = filteredExpenses
          .where((expense) => expense.date.isBefore(endOfDay))
          .toList();
    }

    // Sort by date (newest first)
    filteredExpenses.sort((a, b) => b.date.compareTo(a.date));
    expenses.assignAll(filteredExpenses);
  }

  // Pick start date for filter
  Future<void> pickStartDate() async {
    final date = await showDatePicker(
      context: Get.context!,
      initialDate: startDate.value ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date != null) startDate.value = date;
  }

  // Pick end date for filter  
  Future<void> pickEndDate() async {
    final date = await showDatePicker(
      context: Get.context!,
      initialDate: endDate.value ?? DateTime.now(),
      firstDate: startDate.value ?? DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date != null) endDate.value = date;
  }

  // Search expenses
  // void searchExpenses(String query) {
  //   if (query.isEmpty) {
  //     _applyFilters();
  //     return;
  //   }

  //   final searchResults = _allExpenses
  //       .where(
  //         (expense) =>
  //             expense.title.toLowerCase().contains(query.toLowerCase()) ||
  //             expense.category.toLowerCase().contains(query.toLowerCase()) ||
  //             (expense.description?.toLowerCase().contains(
  //                   query.toLowerCase(),
  //                 ) ??
  //                 false),
  //       )
  //       .toList();

  //   expenses.assignAll(searchResults);
  // }

  // Get expenses by category
  Map<String, double> getExpensesByCategory() {
    final Map<String, double> categoryTotals = {};

    for (final expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0) + expense.amount;
    }

    return categoryTotals;
  }

  // Get monthly expenses
  List<Expense> getMonthlyExpenses([DateTime? month]) {
    final targetMonth = month ?? DateTime.now();
    return expenses
        .where(
          (expense) =>
              expense.date.year == targetMonth.year &&
              expense.date.month == targetMonth.month,
        )
        .toList();
  }

  // Get total amount
  double getTotalAmount([List<Expense>? expenseList]) {
    final list = expenseList ?? expenses;
    return list.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }

  // Get total expenses count
  int getExpensesCount() => expenses.length;

  // Export expenses (placeholder)
  Future<void> exportExpenses() async {
    try {
      // Implement export functionality here
      // Could be CSV, PDF, etc.
      AppHelpers.showInfo('Export functionality coming soon!');
    } catch (e) {
      AppHelpers.showError('Export failed: ${e.toString()}');
    }
  }
}
