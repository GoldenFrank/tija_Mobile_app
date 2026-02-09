import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String currency;
  final int monthStartDay;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.currency = 'KES',
    this.monthStartDay = 1,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    return UserModel(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      currency: data['currency'] ?? 'KES',
      monthStartDay: data['monthStartDay'] ?? 1,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'currency': currency,
      'monthStartDay': monthStartDay,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? currency,
    int? monthStartDay,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      currency: currency ?? this.currency,
      monthStartDay: monthStartDay ?? this.monthStartDay,
    );
  }
}
