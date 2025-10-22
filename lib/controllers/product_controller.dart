import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/product.dart';

class ProductController extends GetxController {
  var allProducts = <Product>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void loadProducts() async {
    isLoading(true);
    final jsonString = await rootBundle.loadString('assets/products.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    allProducts.value = jsonList.map((json) => Product.fromJson(json)).toList();
    isLoading(false);
  }

  List<Product> get saleProducts => allProducts.where((p) => p.badge != null && p.badge!.startsWith('-')).toList();

  List<Product> get newProducts => allProducts.where((p) => p.badge == 'NEW').toList();
}
