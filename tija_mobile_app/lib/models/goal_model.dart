import 'package:cloud_firestore/cloud_firestore.dart';

class GoalModel {
  final String id;
  final String name;
  final double targetAmount;
  final double savedAmount;
  final String currency;
  final DateTime targetDate;
  final String type;
  final String note;
  final DateTime? createdAt;

  GoalModel({
    required this.id,
    required this.name,
    required this.targetAmount,
    this.savedAmount = 0,
    required this.currency,
    required this.targetDate,
    required this.type,
    this.note = '',
    this.createdAt,
  });

  factory GoalModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    DateTime tDate;
    final dateData = data['targetDate'];
    if (dateData is Timestamp) {
      tDate = dateData.toDate();
    } else {
      tDate = DateTime.now().add(const Duration(days: 30));
    }

    DateTime? created;
    if (data['createdAt'] is Timestamp) {
      created = (data['createdAt'] as Timestamp).toDate();
    }

    return GoalModel(
      id: doc.id,
      name: data['name'] ?? 'Goal',
      targetAmount: (data['targetAmount'] as num?)?.toDouble() ?? 0.0,
      savedAmount: (data['savedAmount'] as num?)?.toDouble() ?? 0.0,
      currency: data['currency'] ?? 'KES',
      targetDate: tDate,
      type: data['type'] ?? 'Emergency Fund',
      note: data['note'] ?? '',
      createdAt: created,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'targetAmount': targetAmount,
      'savedAmount': savedAmount,
      'currency': currency,
      'targetDate': Timestamp.fromDate(targetDate),
      'type': type,
      'note': note,
      if (createdAt != null) 'createdAt': Timestamp.fromDate(createdAt!),
    };
  }
}
