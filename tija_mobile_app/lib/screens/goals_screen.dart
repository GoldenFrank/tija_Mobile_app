import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/currency_formatter.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';
import '../widgets/goal_card.dart';
import '../models/goal_model.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: Text(
          "Savings Goals",
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.primaryBlue),
            onPressed: () => _showAddGoalModal(context),
          ),
        ],
      ),
      body: StreamBuilder<List<GoalModel>>(
        stream: firestore.streamGoals(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return _buildEmptyState(context);
          }

          final goals = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: goals.length,
            itemBuilder: (context, index) {
              final goal = goals[index];

              final double target = goal.targetAmount;
              final double saved = goal.savedAmount;
              final DateTime targetDate = goal.targetDate;

              final now = DateTime.now();
              int monthsLeft =
                  ((targetDate.year - now.year) * 12) +
                  targetDate.month -
                  now.month;

              if (monthsLeft <= 0) monthsLeft = 1;

              final double monthlyAmount = target > 0
                  ? (target - saved) / monthsLeft
                  : 0;

              final double progress = target > 0
                  ? (saved / target).clamp(0, 1)
                  : 0;

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: GoalCard(
                  goalName: goal.name,
                  goalType: goal.type,
                  targetAmount: CurrencyFormatter.format(target),
                  monthlyTarget: CurrencyFormatter.format(monthlyAmount),
                  currency: goal.currency,
                  progressPercentage: progress,
                  insight:
                      "Save ${goal.currency} ${CurrencyFormatter.format(monthlyAmount)} monthly to reach this goal by ${DateFormat('MMM yyyy').format(targetDate)}",
                  onTap: () => _showGoalDetailModal(context, goal),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.flag,
              size: 48,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No Goals Yet",
            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "Set a target and track your savings journey.",
            style: GoogleFonts.inter(color: Colors.grey),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => _showAddGoalModal(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
            child: Text(
              "Create New Goal",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showGoalDetailModal(BuildContext context, GoalModel goal) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  goal.name,
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            Text(goal.type, style: GoogleFonts.inter(color: Colors.grey)),
            const SizedBox(height: 24),
            LinearProgressIndicator(
              value: (goal.savedAmount / goal.targetAmount).clamp(0, 1),
              minHeight: 12,
              backgroundColor: Colors.grey.shade100,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.tijaGreen),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${goal.currency} ${CurrencyFormatter.format(goal.savedAmount)} saved",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Goal: ${goal.currency} ${CurrencyFormatter.format(goal.targetAmount)}",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.successGreen,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text(
                      "Top Up",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () => _updateGoalAmount(context, goal, true),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.remove, color: Colors.white),
                    label: const Text(
                      "Withdraw",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () => _updateGoalAmount(context, goal, false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (goal.note.isNotEmpty) ...[
              const Text(
                "Motivation",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                goal.note,
                style: const TextStyle(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 24),
            ],
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => _confirmDeleteGoal(context, goal),
                child: const Text(
                  "Delete Goal",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateGoalAmount(BuildContext context, GoalModel goal, bool isAdding) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isAdding ? "Top Up Goal" : "Withdraw from Goal"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            prefixText: "${goal.currency} ",
            hintText: "Enter amount",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final amount = double.tryParse(controller.text) ?? 0;
              if (amount <= 0) return;

              double newTotal = isAdding
                  ? goal.savedAmount + amount
                  : goal.savedAmount - amount;
              if (newTotal < 0) newTotal = 0;

              await FirestoreService().updateGoalAmount(goal.id, newTotal);

              if (ctx.mounted) {
                Navigator.pop(ctx);
                Navigator.pop(context); // Close detail modal
                if (isAdding && newTotal >= goal.targetAmount) {
                  _showCelebration(context, goal);
                }
              }
            },
            child: Text(isAdding ? "Add" : "Withdraw"),
          ),
        ],
      ),
    );
  }

  void _showCelebration(BuildContext context, GoalModel goal) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("🎉 Goal Achieved!"),
        content: Text(
          "Congratulations! You've reached your target of ${goal.currency} ${CurrencyFormatter.format(goal.targetAmount)} for ${goal.name}!",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Awesome!"),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteGoal(BuildContext context, GoalModel goal) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Goal?"),
        content: Text("Are you sure you want to delete '${goal.name}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await FirestoreService().deleteGoal(goal.id);
              if (ctx.mounted) {
                Navigator.pop(ctx);
                Navigator.pop(context);
              }
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddGoalModal(BuildContext context) {
    final nameController = TextEditingController();
    final targetController = TextEditingController();
    final noteController = TextEditingController();

    String selectedType = 'Emergency Fund';
    DateTime selectedDate = DateTime.now().add(const Duration(days: 365));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "New Goal",
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Goal Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedType,
                  decoration: const InputDecoration(
                    labelText: "Goal Type",
                    border: OutlineInputBorder(),
                  ),
                  items:
                      [
                            'Emergency Fund',
                            'Rent Buffer',
                            'Travel',
                            'Credit Card Payoff',
                            'Eating Out Control',
                          ]
                          .map(
                            (t) => DropdownMenuItem(value: t, child: Text(t)),
                          )
                          .toList(),
                  onChanged: (v) => setState(() => selectedType = v!),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: targetController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Target Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                    );
                    if (date != null) {
                      setState(() => selectedDate = date);
                    }
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: "Target Date",
                      border: OutlineInputBorder(),
                    ),
                    child: Text(DateFormat('MMM d, yyyy').format(selectedDate)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: noteController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: "Why this goal matters",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                    ),
                    onPressed: () async {
                      if (nameController.text.isEmpty ||
                          targetController.text.isEmpty) {
                        return;
                      }

                      final goal = GoalModel(
                        id: '',
                        name: nameController.text.trim(),
                        targetAmount:
                            double.tryParse(targetController.text) ?? 0,
                        currency: 'KES',
                        targetDate: selectedDate,
                        type: selectedType,
                        note: noteController.text.trim(),
                        createdAt: DateTime.now(),
                      );

                      await FirestoreService().addGoal(goal);

                      if (context.mounted) Navigator.pop(context);
                    },
                    child: const Text(
                      "Create Goal",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
