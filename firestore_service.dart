import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance.collection('amcs');

  Future<void> addAMC({
    required String company,
    required String product,
    required int tenure,
    required double cost,
  }) async {
    final now = DateTime.now();
    final expiry = DateTime(now.year, now.month + tenure, now.day);
    final reminder = expiry.subtract(const Duration(days: 30));

    await _db.add({
      'company': company,
      'product': product,
      'purchaseDate': now,
      'tenure': tenure,
      'expiryDate': expiry,
      'reminderDate': reminder,
      'cost': cost,
      'reminderSent': false,
      'mobile': '9999999999',
      'email': 'test@email.com',
    });
  }
}
