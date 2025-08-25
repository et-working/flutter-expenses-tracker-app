import 'package:expense_tracker_app/models/models.dart';

class StorageService {
  static Future<List<Expense>> getExpenses() async {
    try {
      // Get logic will write here, but i didnt setup
     return [];
    } catch (e) {
      throw Exception('Failed to load expenses: $e');
    }
  }

  // Save expense
  static Future<Expense> saveExpense(Expense expense) async {
    try {
      final id = expense.id ?? DateTime.now().millisecondsSinceEpoch.toString();
      final expenseWithId = expense.copyWith(id: id);
      // Post logic will write here, but i didnt setup
      return expenseWithId;
    } catch (e) {
      throw Exception('Failed to save expense: $e');
    }
  }

  // Update expense
  static Future<Expense> updateExpense(Expense expense) async {
    try {
      // Post logic will write here, but i didnt setup
      return expense;
    } catch (e) {
      throw Exception('Failed to update expense: $e');
    }
  }

  // Delete expense
  static Future<void> deleteExpense(String id) async {
    try {
      // Delete logic will write here, but i didnt setup
    } catch (e) {
      throw Exception('Failed to delete expense: $e');
    }
  }

  // Theme methods
  static Future<String> getThemeMode() async {
    try {
      // Get logic will write here, but i didnt setup
      return 'light';
    } catch (e) {
      return 'light';
    }
  }

  static Future<void> saveThemeMode(String mode) async {
    try {
      // Post logic will write here, but i didnt setup
    } catch (e) {
      throw Exception('Failed to save theme mode: $e');
    }
  }
}
