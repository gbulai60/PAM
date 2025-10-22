class Product {
  final String id;
  final String brand;
  final String name;
  final double price;
  final double? discountPrice;
  final String imagePath;
  final double rating;
  final int reviewCount;
  final String? badge;

  Product({
    required this.id,
    required this.brand,
    required this.name,
    required this.price,
    this.discountPrice,
    required this.imagePath,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.badge,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      brand: json['brand'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      discountPrice: json['discountPrice'] != null ? (json['discountPrice'] as num).toDouble() : null,
      imagePath: json['imagePath'],
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 0,
      reviewCount: json['reviewCount'] ?? 0,
      badge: json['badge'],
    );
  }
}
