import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import '../providers/app_state.dart';
import '../services/mpesa_parser_service.dart';
import 'package:intl/intl.dart';
import '../utils/currency_formatter.dart';
import '../theme/app_colors.dart';
import '../models/transaction_model.dart';

import '../widgets/skeleton_loader.dart';

class SpendingAnalysisScreen extends StatefulWidget {
  const SpendingAnalysisScreen({super.key});

  @override
  State<SpendingAnalysisScreen> createState() => _SpendingAnalysisScreenState();
}

class _SpendingAnalysisScreenState extends State<SpendingAnalysisScreen> {
  String selectedPeriod = 'This Month';
  final MpesaParserService _parserService = MpesaParserService();
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final transactions = appState.transactions;

    // Filter transactions by selected period
    final filteredTransactions = _filterTransactions(
      transactions,
      selectedPeriod,
    );

    // Aggregation logic
    final categoryTotals = _aggregateByCategory(filteredTransactions);
    final totalSpent = categoryTotals.values.fold(0.0, (sum, val) => sum + val);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Analytics",
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodSelector(),
            const SizedBox(height: 24),

            // Spending Breakdown Card
            Container(
              height: 320,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: appState.isLoading
                  ? const Center(
                      child: SkeletonLoader(
                        width: double.infinity,
                        height: 200,
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Spending Breakdown",
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "KES ${CurrencyFormatter.format(totalSpent)}",
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: categoryTotals.isEmpty
                              ? const Center(
                                  child: Text(
                                    "No data for this period",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                )
                              : Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: AspectRatio(
                                        aspectRatio: 1,
                                        child: PieChart(
                                          PieChartData(
                                            sectionsSpace: 2,
                                            centerSpaceRadius: 35,
                                            sections: _generatePieSections(
                                              categoryTotals,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    Expanded(
                                      flex: 2,
                                      child: _buildLegend(categoryTotals),
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 24),

            // M-PESA Upload Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade600, Colors.teal.shade500],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.file_upload_outlined,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Import M-PESA",
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Upload your unlocked PDF statement for detailed analysis.",
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isUploading ? null : _pickMpesaFile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isUploading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Select PDF Statement"),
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

  List<TransactionModel> _filterTransactions(
    List<TransactionModel> transactions,
    String period,
  ) {
    final now = DateTime.now();
    DateTime cutoff;

    if (period == 'This Month') {
      cutoff = DateTime(now.year, now.month, 1);
    } else if (period == 'Last Month') {
      cutoff = DateTime(now.year, now.month - 1, 1);
    } else {
      cutoff = now.subtract(const Duration(days: 90));
    }

    return transactions
        .where((tx) => tx.date.isAfter(cutoff) && tx.isExpense)
        .toList();
  }

  Map<String, double> _aggregateByCategory(
    List<TransactionModel> transactions,
  ) {
    final Map<String, double> totals = {};
    for (var tx in transactions) {
      totals[tx.category] = (totals[tx.category] ?? 0) + tx.amount;
    }
    return totals;
  }

  List<PieChartSectionData> _generatePieSections(
    Map<String, double> categoryTotals,
  ) {
    final List<PieChartSectionData> sections = [];
    final categories = categoryTotals.keys.toList();
    final total = categoryTotals.values.fold(0.0, (sum, val) => sum + val);

    for (int i = 0; i < categories.length; i++) {
      final category = categories[i];
      final value = categoryTotals[category]!;
      final percentage = (value / total * 100).toStringAsFixed(1);
      final color = AppColors.getCategoryColor(category);

      sections.add(
        PieChartSectionData(
          color: color,
          value: value,
          title: '$percentage%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          badgeWidget: _Badge(category, size: 30, borderColor: color),
          badgePositionPercentageOffset: 1.1,
        ),
      );
    }
    return sections;
  }

  Widget _buildPeriodSelector() {
    final periods = ['This Month', 'Last Month', '3 Months'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: periods.map((period) {
          final isSelected = selectedPeriod == period;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => setState(() => selectedPeriod = period),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryBlue : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  period,
                  style: GoogleFonts.inter(
                    color: isSelected ? Colors.white : Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLegend(Map<String, double> categoryTotals) {
    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return ListView.builder(
      itemCount: sortedCategories.length > 5 ? 5 : sortedCategories.length,
      itemBuilder: (context, index) {
        final entry = sortedCategories[index];
        final color = AppColors.getCategoryColor(entry.key);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  entry.key,
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                "KES ${CurrencyFormatter.format(entry.value)}",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickMpesaFile() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Important"),
        content: const Text(
          "Please ensure your M-PESA statement PDF is UNLOCKED (no password).\n\n"
          "If it has a password, open it, choose 'Print', and save as a new PDF.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Select File"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isUploading = true);

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && mounted) {
        final path = result.files.single.path!;
        final transactions = await _parserService.parseStatement(path);

        if (transactions.isEmpty) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("No transactions found in statement."),
              ),
            );
          }
          return;
        }

        final appState = Provider.of<AppState>(context, listen: false);
        final List<TransactionModel> txModels = transactions
            .map(
              (tx) => TransactionModel(
                id: '',
                amount: tx.amount,
                category: tx.category,
                date: DateTime.tryParse(tx.date) ?? DateTime.now(),
                isExpense: tx.isExpense,
                note: tx.details,
                createdAt: DateTime.now(),
              ),
            )
            .toList();

        await appState.addTransactions(txModels);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content: Text(
                "Success! ${transactions.length} transactions imported.",
              ),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(backgroundColor: Colors.red, content: Text("Error: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final double size;
  final Color borderColor;

  const _Badge(this.text, {required this.size, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: PieChart.defaultDuration,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 2),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withOpacity(.5),
            offset: const Offset(3, 3),
            blurRadius: 3,
          ),
        ],
      ),
      padding: EdgeInsets.all(size * .15),
      child: Center(
        child: Text(
          _getInitials(text),
          style: TextStyle(
            fontSize: size * .3,
            fontWeight: FontWeight.bold,
            color: borderColor,
          ),
        ),
      ),
    );
  }

  String _getInitials(String text) {
    final words = text.split(' ');
    if (words.length > 1) {
      return (words[0][0] + words[1][0]).toUpperCase();
    }
    return text.substring(0, text.length > 2 ? 2 : text.length).toUpperCase();
  }
}
