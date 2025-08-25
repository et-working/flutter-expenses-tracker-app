import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    this.controller,
    required this.title,
    required this.desc,
    required this.deleteOnPressed,
    super.key,
  });
  final AddExpenseController? controller;
  final String title;
  final String desc;
  final Function? deleteOnPressed;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorConstants.white,
      title: Text(title, style: TextStyle(color: ColorConstants.tertiary)),
      content: Text(desc),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (deleteOnPressed != null) deleteOnPressed!();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorConstants.error,
            foregroundColor: ColorConstants.white,
          ),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
