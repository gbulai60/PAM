import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../domain/entities/feed_header.dart';
import '../../domain/entities/feed_section.dart';
import '../../data/models/product_model.dart';

class ProductController extends GetxController {
  var isLoading = true.obs;

  var header = Rxn<FeedHeader>();
  var saleSection = Rxn<FeedSection>();
  var newSection = Rxn<FeedSection>();

  static const baseUrl = "https://test-api-jlbn.onrender.com/v3";

  @override
  void onInit() {
    fetchFeed();
    super.onInit();
  }

  Future<void> fetchFeed() async {
    try {
      isLoading.value = true;

      final res = await http.get(Uri.parse("$baseUrl/feed"));
      final data = json.decode(res.body);

      // HEADER
      final h = data["header"];
      header.value = FeedHeader(
        title: h["title"],
        imageUrl: h["bannerImage"],
      );

      // SALE SECTION
      final sale = data["sections"][0];
      final saleItems = (sale["items"] as List)
          .map((e) => ProductModel.fromFeedJson(e))
          .toList();

      saleSection.value = FeedSection(
        title: sale["title"],
        subtitle: sale["subtitle"],
        items: saleItems,
      );

      // NEW SECTION
      final newSec = data["sections"][1];
      final newItems = (newSec["items"] as List)
          .map((e) => ProductModel.fromFeedJson(e))
          .toList();

      newSection.value = FeedSection(
        title: newSec["title"],
        subtitle: newSec["subtitle"],
        items: newItems,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
