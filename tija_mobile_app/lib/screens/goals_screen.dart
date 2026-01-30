import 'package:flutter/material.dart';
import '../widgets/index.dart';
import '../theme/app_colors.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Financial Goals',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Goal Cards
            GoalCard(
              goalName: 'Vacation Fund',
              targetAmount: '500,000',
              currency: 'KES',
              progressPercentage: 0.65,
              insight: 'Save KES 5,000 per month to reach your goal in 16 months.',
            ),
            const SizedBox(height: 16),
            GoalCard(
              goalName: 'Investment Fund',
              targetAmount: '1,000,000',
              currency: 'KES',
              progressPercentage: 0.40,
              insight: 'Increasing savings by KES 2,000/month will help you reach your goal faster.',
            ),
            const SizedBox(height: 16),
            GoalCard(
              goalName: 'Emergency Fund',
              targetAmount: '200,000',
              currency: 'KES',
              progressPercentage: 0.85,
              insight: 'Almost there! Just KES 30,000 more to complete your emergency fund.',
            ),
            const SizedBox(height: 24),
            // Add New Goal Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showAddGoalDialog(context);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add),
                    const SizedBox(width: 8),
                    Text(
                      'Add New Goal',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Goal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Goal name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Target amount (KES)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Create Goal'),
          ),
        ],
      ),
    );
  }
}
