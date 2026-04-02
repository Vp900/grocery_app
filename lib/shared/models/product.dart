class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String image;
  final String categoryId;
  final String unit;
  final bool isAvailable;
  final int? discount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.image,
    required this.categoryId,
    required this.unit,
    this.isAvailable = true,
    this.discount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      image: json['image'],
      categoryId: json['categoryId'],
      unit: json['unit'],
      isAvailable: json['isAvailable'] ?? true,
      discount: json['discount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'image': image,
      'categoryId': categoryId,
      'unit': unit,
      'isAvailable': isAvailable,
      'discount': discount,
    };
  }
}
