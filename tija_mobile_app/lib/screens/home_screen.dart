import 'package:flutter/material.dart';
import '../widgets/index.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TijaText(fontSize: 24),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Total Balance Card
            const BalanceCard(
              label: 'Total Balance',
              amount: '120,450',
              currency: 'KES',
            ),
            const SizedBox(height: 24),
            // Monthly Spending Section
            const SpendingSection(
              label: 'Monthly Spending',
              amount: 'KES 45,230',
            ),
            const SizedBox(height: 24),
            // AI Banner
            AIBanner(
              onTap: () {
                // AI tips action
              },
            ),
            const SizedBox(height: 24),
            // Recent Transactions Pie Chart
            PieChartPlaceholder(
              title: 'Recent Transactions',
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
