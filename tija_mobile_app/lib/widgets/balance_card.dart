import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BalanceCard extends StatelessWidget {
  final String label;
  final String amount;
  final String currency;
  final int? trend;
  final VoidCallback? onToggleHide;

  const BalanceCard({
    super.key,
    required this.label,
    required this.amount,
    required this.currency,
    this.trend,
    this.onToggleHide,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                if (onToggleHide != null)
                  IconButton(
                    icon: const Icon(
                      Icons.visibility_off_outlined,
                      size: 20,
                      color: AppColors.textTertiary,
                    ),
                    onPressed: onToggleHide,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: currency,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  TextSpan(
                    text: ' $amount',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors
                          .primaryBlue, // Changed from tijaGreen for better branding
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            if (trend != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    trend! >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 16,
                    color: trend! >= 0
                        ? AppColors.successGreen
                        : AppColors.errorRed,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${trend! >= 0 ? '+' : ''}$trend% from last month',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: trend! >= 0
                          ? AppColors.successGreen
                          : AppColors.errorRed,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
