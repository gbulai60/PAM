import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSource(this.client);

  static const baseUrl = "https://test-api-jlbn.onrender.com/v3";

  Future<List<ProductModel>> getFeed() async {
    final res = await client.get(Uri.parse("$baseUrl/feed"));

    if (res.statusCode != 200) {
      throw Exception("Failed to load feed");
    }

    final data = json.decode(res.body);

    final sections = data["sections"] as List;

    final List<ProductModel> products = [];

    for (var section in sections) {
      for (var item in section["items"]) {
        products.add(ProductModel.fromFeedJson(item));
      }
    }

    return products;
  }

  Future<ProductModel> getDetails() async {
    final res = await client.get(Uri.parse("$baseUrl/feed/details"));

    if (res.statusCode != 200) {
      throw Exception("Failed to load details");
    }

    final data = json.decode(res.body);

    return ProductModel.fromDetailsJson(data);
  }
}
