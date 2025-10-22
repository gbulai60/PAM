import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laboratorul_unu/pages/product_details_page.dart';
import '../controllers/product_controller.dart';
import '../models/product.dart';
import '../widgets/banner_section.dart';
import '../widgets/section_header.dart';
import '../widgets/product_card.dart';
import '../constants/colors.dart';

class ShopHomePage extends StatelessWidget {
  final ProductController _productController = Get.put(ProductController());

  ShopHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const BannerSection(
                title: 'Street clothes',
                backgroundImage: 'assets/images/banner_bg.jpg',
              ),
              const SizedBox(height: 37),
              Obx(() {
                if (_productController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return _buildSaleSection(_productController.saleProducts);
              }),
              const SizedBox(height: 40),
              Obx(() {
                if (_productController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return _buildNewSection(_productController.newProducts);
              }),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaleSection(List<Product> saleProducts) {
    return Column(
      children: [
        SectionHeader(
          title: 'Sale',
          subtitle: 'Super summer sale',
          onViewAll: () {},
        ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: saleProducts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: ProductCard(
                  product: saleProducts[index],
                  onTap: () {
                    Get.to(() => ProductDetailsPage(product: saleProducts[index]));
                  },
                  onFavorite: () {},
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNewSection(List<Product> newProducts) {
    return Column(
      children: [
        SectionHeader(
          title: 'New',
          subtitle: "You've never seen it before!",
          onViewAll: () {},
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: newProducts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: SizedBox(
                  width: 140,
                  child: ProductCard(
                    product: newProducts[index],
                    onTap: () {
                      Get.to(() => ProductDetailsPage(product: newProducts[index]));
                    },
                    onFavorite: () {},
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
