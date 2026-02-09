import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import '../utils/currency_formatter.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_colors.dart';
import 'dart:async';

class AppState extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  StreamSubscription? _subscription;
  StreamSubscription? _authSubscription;

  AppState() {
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        loadUser();
        initSubscription();
      } else {
        clear();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }

  List<TransactionModel> _transactions = [];
  UserModel? _userProfile;
  double _totalBalance = 0;
  double _spentToday = 0;
  double _spentWeek = 0;
  double _spentMonth = 0;
  bool _isLoading = true;
  Map<String, double> _categoryTotals = {};

  List<TransactionModel> get transactions => _transactions;
  UserModel? get userProfile => _userProfile;
  double get totalBalance => _totalBalance;
  double get spentToday => _spentToday;
  bool get isLoading => _isLoading;

  String get currency => _userProfile?.currency ?? 'KES';

  String get formattedBalance =>
      CurrencyFormatter.formatWithCurrency(_totalBalance, currency: currency);
  String get formattedSpentToday =>
      CurrencyFormatter.formatWithCurrency(_spentToday, currency: currency);

  String getSpent(String filter) {
    if (filter == 'Week') {
      return CurrencyFormatter.formatWithCurrency(
        _spentWeek,
        currency: currency,
      );
    }
    if (filter == 'Month') {
      return CurrencyFormatter.formatWithCurrency(
        _spentMonth,
        currency: currency,
      );
    }
    return CurrencyFormatter.formatWithCurrency(
      _spentToday,
      currency: currency,
    );
  }

  List<PieChartSectionData> get categoryBreakdown {
    if (_categoryTotals.isEmpty) return [];

    final colors = [
      AppColors.primaryBlue,
      Colors.orange,
      Colors.green,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.amber,
    ];

    int colorIndex = 0;
    return _categoryTotals.entries.map((entry) {
      final color = colors[colorIndex % colors.length];
      colorIndex++;
      return PieChartSectionData(
        color: color,
        value: entry.value,
        radius: 10,
        showTitle: false,
      );
    }).toList();
  }

  Future<void> loadUser() async {
    _userProfile = await _firestoreService.getUserSettings();
    notifyListeners();
  }

  void initSubscription() {
    _subscription?.cancel();
    _subscription = _firestoreService.streamTransactions().listen((data) {
      _transactions = data;
      _calculateStats();
      _isLoading = false;
      notifyListeners();
    });
  }

  void disposeSubscription() {
    _subscription?.cancel();
    _subscription = null;
  }

  void _calculateStats() {
    double bal = 0;
    double todayTotal = 0;
    double weekTotal = 0;
    double monthTotal = 0;
    Map<String, double> catTotals = {};

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(Duration(days: now.weekday - 1));
    final monthStart = DateTime(now.year, now.month, 1);

    for (var tx in _transactions) {
      double amount = tx.amount;
      bool isExpense = tx.isExpense;
      String category = tx.category;

      // Balance calculation
      if (isExpense) {
        bal -= amount;
      } else {
        bal += amount;
      }

      // Filtered Expense calculations
      if (isExpense) {
        // Compare normalized dates (Issue 5 fix)
        final txDateOnly = DateTime(tx.date.year, tx.date.month, tx.date.day);

        if (txDateOnly.isAtSameMomentAs(today)) {
          todayTotal += amount;
        }
        if (txDateOnly.isAfter(
          weekStart.subtract(const Duration(seconds: 1)),
        )) {
          weekTotal += amount;
        }
        if (txDateOnly.isAfter(
          monthStart.subtract(const Duration(seconds: 1)),
        )) {
          monthTotal += amount;
        }

        // Category breakdown
        catTotals[category] = (catTotals[category] ?? 0) + amount;
      }
    }
    _totalBalance = bal;
    _spentToday = todayTotal;
    _spentWeek = weekTotal;
    _spentMonth = monthTotal;
    _categoryTotals = catTotals;
  }

  void clear() {
    _subscription?.cancel();
    _transactions = [];
    _totalBalance = 0;
    _spentToday = 0;
    _isLoading = true;
    notifyListeners();
  }

  Future<void> addTransaction({
    required double amount,
    required String category,
    required bool isExpense,
    DateTime? date,
    String? note,
  }) async {
    final transaction = TransactionModel(
      id: '', // Firestore will generate this
      amount: amount,
      category: category,
      date: date ?? DateTime.now(),
      isExpense: isExpense,
      note: note ?? '',
      createdAt: DateTime.now(),
    );
    await _firestoreService.addTransaction(transaction);
  }

  Future<void> addTransactions(List<TransactionModel> transactions) async {
    await _firestoreService.addTransactions(transactions);
  }

  Future<void> refreshSettings() async {
    await loadUser();
  }

  Future<void> resetUserData() async {
    _transactions = [];
    _calculateStats();
    notifyListeners();
  }
}
