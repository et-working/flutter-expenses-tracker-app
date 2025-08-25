import 'package:expense_tracker_app/modules/modules.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:expense_tracker_app/shared/shared.dart';

class ThemeController extends GetxController {
  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadThemePreference();
  }

  // Load theme preference 
  Future<void> loadThemePreference() async {
    try {
      final savedTheme = await StorageService.getThemeMode();
      isDarkMode.value = savedTheme == 'dark';
    } catch (e) {
      isDarkMode.value = false;
    }
  }

  // Change theme
  Future<void> changeTheme() async {
    try {
      isDarkMode.value = !isDarkMode.value;

      // Save to db
      await StorageService.saveThemeMode(isDarkMode.value ? 'dark' : 'light');

      Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    } catch (e) {
      AppHelpers.showError('Failed to change theme: ${e.toString()}');
    }
  }

  Future<void> setTheme(bool dark) async {
    try {
      isDarkMode.value = dark;
      await StorageService.saveThemeMode(dark ? 'dark' : 'light');
      Get.changeThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
    } catch (e) {
      AppHelpers.showError('Failed to set theme: ${e.toString()}');
    }
  }
}
