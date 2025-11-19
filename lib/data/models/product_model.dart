import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.brand,
    required super.name,
    required super.price,
    super.oldPrice,
    super.discountValue,
    required super.imageUrl,
    super.rating,
    super.reviewCount,
    super.isNew,
    super.isFavorite,
    super.description,
    super.sizes,
    super.relatedProducts,
  });

  factory ProductModel.fromFeedJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"].toString(),
      brand: json["brand"] ?? "",
      name: json["name"] ?? json["title"] ?? "",
      price: _toDouble(json["newPrice"] ?? json["price"]) ?? 0,
      oldPrice: _toDouble(json["oldPrice"]),
      discountValue: _parseDiscount(json["discount"]),
      imageUrl: json["image"] ?? "",
      rating: _toDouble(json["rating"]) ?? 0,
      reviewCount: json["reviews"] ?? json["reviewsCount"] ?? 0,
      isNew: json["isNew"] ?? false,
      isFavorite: json["isFavorite"] ?? false,
    );
  }

  //
  // ----------------------------
  // PRODUCT DETAILS JSON
  // ----------------------------
  //
  factory ProductModel.fromDetailsJson(Map<String, dynamic> json) {
    final p = json["product"];

    final related = (json["relatedProducts"] as List<dynamic>?)
        ?.map((e) => ProductModel(
      id: e["id"].toString(),
      brand: e["brand"] ?? "",
      name: e["title"] ?? "",
      price: _toDouble(e["price"]) ?? 0,
      oldPrice: _toDouble(e["oldPrice"]),
      discountValue: _parseDiscount(e["discount"]),
      imageUrl: e["image"] ?? "",
      rating: _toDouble(e["rating"]) ?? 0,
      reviewCount: e["reviewsCount"] ?? 0,
    ))
        .toList();

    return ProductModel(
      id: p["id"].toString(),
      brand: p["brand"] ?? "",
      name: p["title"] ?? "",
      price: _toDouble(p["price"]) ?? 0,
      imageUrl: _extractPrimaryImage(p),
      rating: _toDouble(p["rating"]) ?? 0,
      reviewCount: p["reviewsCount"] ?? 0,
      description: p["description"],
      sizes: (p["sizes"] as List?)?.map((e) => e.toString()).toList(),
      relatedProducts: related,
    );
  }

  //
  // ----------------------------
  // HELPERS
  // ----------------------------
  //
  static double? _toDouble(dynamic v) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v);
    return null;
  }

  static double? _parseDiscount(dynamic v) {
    if (v == null) return null;

    if (v is num) return v.toDouble();

    if (v is String) {
      final clean = v.replaceAll(RegExp(r'[%\-]'), "");
      return double.tryParse(clean);
    }
    return null;
  }

  static String _extractPrimaryImage(Map<String, dynamic> p) {
    final colors = p["colors"] as List?;

    if (colors != null && colors.isNotEmpty) {
      final images = colors.first["images"] as List?;

      if (images != null && images.isNotEmpty) {
        final raw = images.first.toString();

        return raw
            .replaceAll('[', '%5B')
            .replaceAll(']', '%5D');
      }
    }

    return "";
  }
}
