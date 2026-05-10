class ProductSize {
  final String size;
  final int quantity;

  ProductSize({
    required this.size,
    required this.quantity,
  });

  factory ProductSize.fromJson(Map<String, dynamic> json) {
    return ProductSize(
      size: json['size'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'size': size,
      'quantity': quantity,
    };
  }
}