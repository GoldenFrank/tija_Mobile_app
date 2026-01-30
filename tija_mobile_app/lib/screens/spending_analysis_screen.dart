import 'package:flutter/material.dart';
import '../widgets/index.dart';
import '../theme/app_colors.dart';

class SpendingAnalysisScreen extends StatelessWidget {
  const SpendingAnalysisScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Spending Analysis',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Bar Chart Placeholder
            _ChartPlaceholder(
              title: 'Monthly Spending Trends',
              height: 220,
            ),
            const SizedBox(height: 24),
            // Pie Chart Placeholder
            PieChartPlaceholder(
              title: 'Spending Categories',
            ),
            const SizedBox(height: 24),
            // Insight Cards
            Text(
              'Insights',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            InsightCard(
              icon: Icons.trending_up,
              text: 'You spend more on food compared to last month.',
            ),
            const SizedBox(height: 12),
            InsightCard(
              icon: Icons.info_outline,
              text: 'Transport costs increased by 15% this month.',
            ),
            const SizedBox(height: 12),
            InsightCard(
              icon: Icons.lightbulb_outline,
              text: 'Consider reducing entertainment expenses to meet your savings goals.',
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ChartPlaceholder extends StatelessWidget {
  final String title;
  final double height;

  const _ChartPlaceholder({
    required this.title,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: height,
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _BarPlaceholder(0.3, 'Jan'),
                      _BarPlaceholder(0.5, 'Feb'),
                      _BarPlaceholder(0.6, 'Mar'),
                      _BarPlaceholder(0.4, 'Apr'),
                      _BarPlaceholder(0.7, 'May'),
                      _BarPlaceholder(0.45, 'Jun'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Monthly spending trend',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarPlaceholder extends StatelessWidget {
  final double percentage;
  final String label;

  const _BarPlaceholder(this.percentage, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 20,
          height: 120 * percentage,
          decoration: BoxDecoration(
            color: AppColors.tijaGreen,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
