import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

import '../providers/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/balance_card.dart';
import '../widgets/spending_section.dart';
import '../models/transaction_model.dart';
import '../widgets/skeleton_loader.dart';
import '../utils/currency_formatter.dart';
import '../utils/transaction_categories.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hideBalance = false;
  String selectedFilter = 'Today';
  String userName = 'User';

  // Removed _loadUserName as it's now handled by AppState loadUser()

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${_getGreeting()},",
              style: GoogleFonts.inter(fontSize: 14, color: Colors.grey),
            ),
            Text(
              appState.userProfile?.name ?? "User",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        elevation: 4,
        onPressed: () => _openQuickExpenseModal(context),
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Card Section
            appState.isLoading
                ? const SkeletonLoader(
                    width: double.infinity,
                    height: 180,
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                  )
                : BalanceCard(
                    label: 'Total Balance',
                    amount: hideBalance ? '••••••' : appState.formattedBalance,
                    currency: appState.userProfile?.currency ?? 'KES',
                    trend: 12,
                    onToggleHide: () =>
                        setState(() => hideBalance = !hideBalance),
                  ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Overview",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                _buildFilterPills(),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: appState.isLoading
                      ? const SkeletonLoader(
                          width: double.infinity,
                          height: 120,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        )
                      : SpendingSection(
                          label: 'Spent $selectedFilter',
                          amount: appState.getSpent(selectedFilter),
                        ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  height: 90,
                  width: 90,
                  child: appState.categoryBreakdown.isEmpty
                      ? Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            shape: BoxShape.circle,
                          ),
                        )
                      : PieChart(
                          PieChartData(
                            centerSpaceRadius: 30,
                            sectionsSpace: 3,
                            sections: appState.categoryBreakdown,
                          ),
                        ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Text(
              "Recent Activity",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            if (appState.isLoading)
              ...List.generate(
                3,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SkeletonLoader(
                    width: double.infinity,
                    height: 72,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              )
            else if (appState.transactions.isEmpty)
              _buildEmptyState()
            else
              ...appState.transactions.take(5).map((tx) {
                return _TransactionTile(transaction: tx);
              }),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterPills() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: ['Today', 'Week', 'Month'].map((filter) {
          final isSelected = selectedFilter == filter;
          return GestureDetector(
            onTap: () => setState(() => selectedFilter = filter),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                filter,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Icon(
            Icons.receipt_long_outlined,
            size: 48,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 8),
          Text(
            "No transactions yet",
            style: GoogleFonts.inter(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _openQuickExpenseModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const QuickExpenseSheet(),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  const _TransactionTile({required this.transaction});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(transaction.category),
      subtitle: Text(DateFormat('MMM d, h:mm a').format(transaction.date)),
      trailing: Text(
        '${transaction.isExpense ? "-" : "+"} ${transaction.isExpense ? "" : " "}${CurrencyFormatter.formatWithCurrency(transaction.amount, currency: context.read<AppState>().currency)}',
        style: TextStyle(
          color: transaction.isExpense
              ? AppColors.errorRed
              : AppColors.successGreen,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class QuickExpenseSheet extends StatefulWidget {
  const QuickExpenseSheet({super.key});

  @override
  State<QuickExpenseSheet> createState() => _QuickExpenseSheetState();
}

class _QuickExpenseSheetState extends State<QuickExpenseSheet> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  bool _isExpense = true;
  String _selectedCategory = TransactionCategories.allExpense().first;

  List<String> get _categories => _isExpense
      ? TransactionCategories.allExpense()
      : TransactionCategories.allIncome();

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              "Add Transaction",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // Toggle Expense/Income
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isExpense = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _isExpense
                            ? AppColors.errorRed.withOpacity(0.1)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isExpense
                              ? AppColors.errorRed
                              : Colors.transparent,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Expense",
                          style: TextStyle(
                            color: _isExpense
                                ? AppColors.errorRed
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isExpense = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !_isExpense
                            ? AppColors.successGreen.withOpacity(0.1)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: !_isExpense
                              ? AppColors.successGreen
                              : Colors.transparent,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Income",
                          style: TextStyle(
                            color: !_isExpense
                                ? AppColors.successGreen
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Amount Input
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                labelText: "Amount",
                prefixText: "${context.read<AppState>().currency} ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
            ),
            const SizedBox(height: 16),

            // Category Dropdown
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedCategory = v!),
            ),
            const SizedBox(height: 16),

            // Note Input
            TextField(
              controller: _noteController,
              decoration: InputDecoration(
                labelText: "Note (Optional)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  final amount = double.tryParse(_amountController.text) ?? 0;
                  if (amount <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter a valid amount")),
                    );
                    return;
                  }

                  await context.read<AppState>().addTransaction(
                    amount: amount,
                    category: _selectedCategory,
                    isExpense: _isExpense,
                    note: _noteController.text.trim(),
                  );

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${_isExpense ? 'Expense' : 'Income'} added successfully!",
                        ),
                        backgroundColor: _isExpense
                            ? AppColors.errorRed
                            : AppColors.successGreen,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Save Transaction",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
