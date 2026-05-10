import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_order.dart';

class OrderService {
  static final _db = FirebaseFirestore.instance;

  static Stream<List<CustomerOrder>> ordersStream() {
    return _db
        .collection('orders')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return CustomerOrder.fromJson(doc.id, doc.data());
      }).toList();
    });
  }

  static Stream<List<CustomerOrder>> invoicesStream() {
    return _db.collection('orders').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => CustomerOrder.fromJson(doc.id, doc.data()))
          .where((order) =>
      order.status == 'confirmed' ||
          order.status == 'processing' ||
          order.status == 'delivered')
          .toList();
    });
  }

  static Future<void> updateStatus({
    required String orderId,
    required String status,
  }) async {
    await _db.collection('orders').doc(orderId).update({
      'status': status,
    });
  }
}