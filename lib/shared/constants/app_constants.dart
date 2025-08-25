import 'package:flutter/material.dart';

class AppConstants {
  // Categories
  static const List<String> categories = [
    'Food & Dining',
    'Transportation',
    'Shopping',
    'Entertainment',
    'Bills & Utilities',
    'Healthcare',
    'Education',
    'Travel',
    'Personal Care',
    'Others',
  ];

  // Category colors
  static const Map<String, Color> categoryColors = {
    'Food & Dining': Colors.orange,
    'Transportation': Colors.blue,
    'Shopping': Colors.purple,
    'Entertainment': Colors.pink,
    'Bills & Utilities': Colors.red,
    'Healthcare': Colors.green,
    'Education': Colors.indigo,
    'Travel': Colors.cyan,
    'Personal Care': Colors.teal,
    'Others': Colors.grey,
  };

  // Category icons
  static const Map<String, IconData> categoryIcons = {
    'Food & Dining': Icons.restaurant,
    'Transportation': Icons.directions_car,
    'Shopping': Icons.shopping_bag,
    'Entertainment': Icons.movie,
    'Bills & Utilities': Icons.receipt_long,
    'Healthcare': Icons.local_hospital,
    'Education': Icons.school,
    'Travel': Icons.flight,
    'Personal Care': Icons.spa,
    'Others': Icons.category,
  };

  // Amount validation
  static const double maxExpenseAmount = 999999.99;
  static const double minExpenseAmount = 0.01;
  static const int maxTitleLength = 50;
  static const int maxDescriptionLength = 200;
}

// Color Constants
class ColorConstants {
  // Primary colors
  static const Color primary = Color(0xFF6366F1);
  static const Color secondary = Color(0xFF8B5CF6);
  static Color tertiary = Colors.black;
  static Color white = Colors.white;
  static Color grey = Colors.grey;
  static Color transparent = Colors.transparent;

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // With opacity
  static Color greyOpacity1 = ColorConstants.grey.withOpacity(0.1);
  static Color greyOpacity3 = ColorConstants.grey.withOpacity(0.3);
  static Color whiteOpacity = ColorConstants.white.withOpacity(0.7);
  static Color greyShade300 = Colors.grey.shade300;
  static Color greyShade600 = Colors.grey.shade600;

  // Gradient colors
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF06B6D4),
    Color(0xFF3B82F6),
  ];
}
