import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String brand;
  final String name;

  final double price;
  final double? oldPrice;
  final double? discountValue;

  final String imageUrl;

  final double rating;
  final int reviewCount;

  final bool isNew;
  final bool isFavorite;

  final String? description;
  final List<String>? sizes;

  final List<Product>? relatedProducts;

  const Product({
    required this.id,
    required this.brand,
    required this.name,
    required this.price,
    this.oldPrice,
    this.discountValue,
    required this.imageUrl,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isNew = false,
    this.isFavorite = false,
    this.description,
    this.sizes,
    this.relatedProducts,
  });

  @override
  List<Object?> get props => [
    id, brand, name, price, oldPrice,
    discountValue, imageUrl, rating,
    reviewCount, isNew, isFavorite,
    description, sizes, relatedProducts
  ];
}
