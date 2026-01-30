import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SpendingSection extends StatelessWidget {
  final String label;
  final String amount;

  const SpendingSection({
    Key? key,
    required this.label,
    required this.amount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            amount,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.tijaGreen,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
