import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';

class CustomListItem extends StatelessWidget {
  const CustomListItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.date,
    this.icon,
    this.iconBgColor,
    this.iconColor,
    this.onTap,
    this.showDivider = false,
    super.key,
  });
  final String title;
  final String subtitle;
  final String amount;
  final String? date;
  final IconData? icon;
  final Color? iconBgColor;
  final Color? iconColor;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBgColor ?? ColorConstants.greyOpacity3,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon ?? Icons.receipt,
              size: 20,
              color: iconColor ?? ColorConstants.grey,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subtitle),
              if (date != null)
                Text(
                  date!,
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorConstants.greyShade600,
                  ),
                ),
            ],
          ),
          trailing: Text(
            amount,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          onTap: onTap,
        ),
        if (showDivider) Divider(height: 1, color: ColorConstants.greyShade300),
      ],
    );
  }
}
