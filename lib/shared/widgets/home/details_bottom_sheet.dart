import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailsBottomSheet extends StatelessWidget {
  const DetailsBottomSheet({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    this.description,
    this.icon,
    this.iconBgColor,
    this.iconColor,
    this.onEdit,
    this.onDelete,
    super.key,
  });
  final String title;
  final String subtitle;
  final String amount;
  final String date;
  final String? description;
  final IconData? icon;
  final Color? iconBgColor;
  final Color? iconColor;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorConstants.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBgColor ?? ColorConstants.greyOpacity3,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon ?? Icons.receipt,
                  color: iconColor ?? ColorConstants.grey,
                ),
              ),
              SizedBoxConstants.w16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: ColorConstants.greyShade600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ColorConstants.error,
                ),
              ),
            ],
          ),
          SizedBoxConstants.h16,
          if (description?.isNotEmpty == true) ...[
            Text(
              "Description",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ColorConstants.grey,
              ),
            ),
            SizedBoxConstants.h8,
            Text(description!, style: const TextStyle(fontSize: 16)),
            SizedBoxConstants.h16,
          ],
          Text(
            "Date",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: ColorConstants.grey,
            ),
          ),
          SizedBoxConstants.h8,
          Text(date, style: const TextStyle(fontSize: 16)),
          SizedBoxConstants.h25,
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.back();
                    onEdit?.call();
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
              ),
              SizedBoxConstants.w10,
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.back();
                    onDelete?.call();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstants.error,
                    foregroundColor: ColorConstants.white,
                  ),
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
