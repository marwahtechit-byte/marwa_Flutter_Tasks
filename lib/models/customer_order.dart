import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerOrder {
  final String id;
  final List<String> items;
  final String status;
  final double totalAmount;
  final String userId;
  final DateTime timestamp;

  CustomerOrder({
    required this.id,
    required this.items,
    required this.status,
    required this.totalAmount,
    required this.userId,
    required this.timestamp,
  });

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }

  factory CustomerOrder.fromJson(String id, Map<String, dynamic> json) {
    DateTime date = DateTime.now();
    final rawDate = json['timestamp'];

    if (rawDate is Timestamp) {
      date = rawDate.toDate();
    }

    return CustomerOrder(
      id: id,
      items: ((json['items'] ?? []) as List).map((e) => e.toString()).toList(),
      status: json['status']?.toString() ?? 'pending',
      totalAmount: _toDouble(json['totalAmount']),
      userId: json['userId']?.toString() ?? '',
      timestamp: date,
    );
  }
}