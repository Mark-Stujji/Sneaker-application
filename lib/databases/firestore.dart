import 'package:cloud_firestore/cloud_firestore.dart';

class Firestore {
  final CollectionReference orders = FirebaseFirestore.instance.collection("orders");

  // save order to database
  Future<void> saveOrder({
    required String userId,
    required  String customerName,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
  }) async {
    await orders.add({
      "userId": userId,
      "customerName": customerName,
      "items": items,
      "totalAmount": totalAmount,
      "status": "pending",
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}