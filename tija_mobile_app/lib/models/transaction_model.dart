import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String id;
  final double amount;
  final String category;
  final DateTime date;
  final String note;
  final bool isExpense;
  final DateTime? createdAt;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    required this.isExpense,
    this.createdAt,
  });

  factory TransactionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    // Improved date parsing logic from AppState
    DateTime txDate;
    final dateData = data['date'];
    if (dateData is Timestamp) {
      txDate = dateData.toDate();
    } else if (dateData is String) {
      txDate = DateTime.tryParse(dateData) ?? DateTime.now();
    } else {
      txDate = DateTime.now();
    }

    DateTime? created;
    if (data['createdAt'] is Timestamp) {
      created = (data['createdAt'] as Timestamp).toDate();
    }

    return TransactionModel(
      id: doc.id,
      amount: (data['amount'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] ?? 'General',
      date: txDate,
      note: data['note'] ?? '',
      isExpense: data['isExpense'] ?? true,
      createdAt: created,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'amount': amount,
      'category': category,
      'date': Timestamp.fromDate(date),
      'note': note,
      'isExpense': isExpense,
      if (createdAt != null) 'createdAt': Timestamp.fromDate(createdAt!),
    };
  }
}
