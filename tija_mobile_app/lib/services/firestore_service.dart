import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/transaction_model.dart';
import '../models/goal_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  FirestoreService() {
    _db.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  String get _uid {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }
    return user.uid;
  }

  // Helper for typed collections
  CollectionReference<TransactionModel> get _transactionsRef => _db
      .collection('users')
      .doc(_uid)
      .collection('transactions')
      .withConverter<TransactionModel>(
        fromFirestore: (snapshot, _) =>
            TransactionModel.fromFirestore(snapshot),
        toFirestore: (model, _) => model.toFirestore(),
      );

  CollectionReference<GoalModel> get _goalsRef => _db
      .collection('users')
      .doc(_uid)
      .collection('goals')
      .withConverter<GoalModel>(
        fromFirestore: (snapshot, _) => GoalModel.fromFirestore(snapshot),
        toFirestore: (model, _) => model.toFirestore(),
      );

  // --------------------
  // TRANSACTIONS
  // --------------------
  Future<void> addTransaction(TransactionModel transaction) async {
    if (transaction.amount <= 0) {
      throw Exception('Amount must be greater than zero');
    }

    if (transaction.category.trim().isEmpty) {
      throw Exception('Category is required');
    }

    try {
      await _transactionsRef.add(transaction);
    } on FirebaseException catch (e) {
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<void> addTransactions(List<TransactionModel> transactions) async {
    final batch = _db.batch();
    for (var tx in transactions) {
      final docRef = _transactionsRef.doc(); // Generate new doc ID
      batch.set(docRef, tx);
    }
    try {
      await batch.commit();
    } on FirebaseException catch (e) {
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Stream<List<TransactionModel>> streamTransactions() {
    try {
      return _transactionsRef
          .orderBy('date', descending: true)
          .limit(100)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    } catch (_) {
      return Stream.value([]);
    }
  }

  // --------------------
  // GOALS
  // --------------------
  Future<void> addGoal(GoalModel goal) async {
    if (goal.name.trim().isEmpty) {
      throw Exception('Goal name is required');
    }

    if (goal.targetAmount <= 0) {
      throw Exception('Target amount must be greater than zero');
    }

    try {
      await _goalsRef.add(goal);
    } on FirebaseException catch (e) {
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Stream<List<GoalModel>> streamGoals() {
    try {
      return _goalsRef
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    } catch (_) {
      return Stream.value([]);
    }
  }

  Future<void> updateGoalAmount(String goalId, double newAmount) async {
    try {
      await _goalsRef.doc(goalId).update({'savedAmount': newAmount});
    } catch (e) {
      throw Exception('Failed to update goal amount: $e');
    }
  }

  Future<void> deleteGoal(String goalId) async {
    try {
      await _goalsRef.doc(goalId).delete();
    } catch (e) {
      throw Exception('Failed to delete goal: $e');
    }
  }

  // --------------------
  // USER SETTINGS
  // --------------------
  Future<UserModel?> getUserSettings() async {
    try {
      final doc = await _db.collection('users').doc(_uid).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<void> updateUserSettings(UserModel user) async {
    try {
      await _db
          .collection('users')
          .doc(_uid)
          .set(user.toFirestore(), SetOptions(merge: true));
    } catch (_) {
      throw Exception('Failed to update settings');
    }
  }
}
