import 'package:expense_tracker_app/shared/constants/app_constants.dart';
import 'package:expense_tracker_app/shared/constants/sized_box_constants.dart';
import 'package:flutter/widgets.dart';

class CustomStatisticsItem extends StatelessWidget {
  const CustomStatisticsItem({
    required this.title,
    required this.value,
    required this.icon,
    super.key,
  });
  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: ColorConstants.white, size: 24),
        SizedBoxConstants.h8,
        Text(
          title,
          style: TextStyle(color: ColorConstants.white, fontSize: 14),
        ),
        SizedBoxConstants.h5,
        Text(
          value,
          style: TextStyle(
            color: ColorConstants.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
