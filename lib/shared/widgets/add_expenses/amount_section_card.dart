import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AmountSectionCard extends StatelessWidget {
  const AmountSectionCard({required this.controller, super.key});
  final AddExpenseController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: ColorConstants.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.greyOpacity3,
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Amount',
            style: TextStyle(
              color: ColorConstants.whiteOpacity,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBoxConstants.h8,
          Row(
            children: [
              Text(
                '\$',
                style: TextStyle(
                  color: ColorConstants.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: controller.amountController,
                  style: TextStyle(
                    color: ColorConstants.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d+\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: '0.00',
                    hintStyle: TextStyle(
                      color: ColorConstants.whiteOpacity,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Please enter an amount';
                    }
                    final amount = double.tryParse(value!);
                    if (amount == null || amount <= 0) {
                      return 'Please enter a valid amount';
                    }
                    if (amount > AppConstants.maxExpenseAmount) {
                      return 'Amount too large';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
