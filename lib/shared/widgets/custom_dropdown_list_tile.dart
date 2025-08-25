import 'package:expense_tracker_app/shared/constants/constants.dart';
import 'package:flutter/material.dart';

class CustomDropdownListTile extends StatelessWidget {
  const CustomDropdownListTile({
    required this.title,
    required this.value,
    required this.hintText,
    required this.itemList,
    required this.onChangedValue,
    super.key,
  });

  final String title;
  final String value;
  final String hintText;
  final List<DropdownMenuItem<String>> itemList;
  final Function(String?) onChangedValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        SizedBoxConstants.h12,
        DropdownButtonFormField<String>(
          value: value.isEmpty ? null : value,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          hint: Text(hintText),
          items: itemList,
          onChanged: onChangedValue,
          validator: (val) {
            if (val == null || val.isEmpty) {
              return 'Please select a category';
            }
            return null;
          },
        ),
        SizedBoxConstants.h12,
      ],
    );
  }
}
