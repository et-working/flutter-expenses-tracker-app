import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class CustomEmptyList extends StatelessWidget {
  const CustomEmptyList({
    required this.icon,
    required this.title,
    required this.desc,
    super.key,
  });
  final IconData icon;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(icon, size: 64, color: ColorConstants.greyShade300),
          SizedBoxConstants.h16,
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: ColorConstants.greyShade600,
            ),
          ),
          SizedBoxConstants.h8,
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(color: ColorConstants.greyShade600),
          ),
          SizedBoxConstants.h16,
        ],
      ),
    );
  }
}
