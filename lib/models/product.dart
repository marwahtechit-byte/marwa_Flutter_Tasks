import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String description;
  final double price;
  final int discount;
  final int rating;
  final String imageUrl;
  final DateTime createdAt;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.description,
    required this.price,
    required this.discount,
    required this.rating,
    required this.imageUrl,
    required this.createdAt,
  });

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  factory Product.fromJson(String id, Map<String, dynamic> json) {
    DateTime date = DateTime.now();
    final rawDate = json['createdAt'];

    if (rawDate is Timestamp) {
      date = rawDate.toDate();
    } else if (rawDate is String) {
      date = DateTime.tryParse(rawDate) ?? DateTime.now();
    }

    return Product(
      id: id,
      name: json['name']?.toString() ?? '',
      brand: json['brand']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: _toDouble(json['price']),
      discount: _toInt(json['discount']),
      rating: _toInt(json['rating']),
      imageUrl: json['imageUrl']?.toString() ?? '',
      createdAt: date,
    );
  }

  Map<String, dynamic> toFirebaseJson() {
    return {
      'name': name,
      'brand': brand,
      'category': category,
      'description': description,
      'price': price,
      'discount': discount,
      'rating': rating,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  Map<String, dynamic> toLocalJson() {
    return {
      'name': name,
      'brand': brand,
      'category': category,
      'description': description,
      'price': price,
      'discount': discount,
      'rating': rating,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}