import 'package:expense_tracker_app/shared/constants/constants.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class AppHelpers {
  // Date formatting
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  static String formatDateShort(DateTime date) {
    return DateFormat('MMM dd').format(date);
  }

  // Currency formatting
  static String formatCurrency(double amount, {String currency = 'RM'}) {
    return '$currency ${amount.toStringAsFixed(2)}';
  }

  // Snackbar
  static void showSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: ColorConstants.success,
      colorText: ColorConstants.white,
      icon: Icon(Icons.check_circle, color: ColorConstants.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  static void showError(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: ColorConstants.error,
      colorText: ColorConstants.white,
      icon: Icon(Icons.error, color: ColorConstants.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  static void showWarning(String message) {
    Get.snackbar(
      'Warning',
      message,
      backgroundColor: ColorConstants.warning,
      colorText: ColorConstants.white,
      icon: Icon(Icons.warning, color: ColorConstants.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  static void showInfo(String message) {
    Get.snackbar(
      'Info',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ColorConstants.info,
      colorText: ColorConstants.white,
      icon: Icon(Icons.info, color: ColorConstants.white),
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }
}
