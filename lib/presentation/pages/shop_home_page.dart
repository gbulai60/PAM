import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/colors.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/feed_section.dart';
import '../controller/product_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/banner_section.dart';
import '../widgets/section_header.dart';
import 'product_details_page.dart';

class ShopHomePage extends StatelessWidget {
  final ProductController _controller = Get.put(ProductController());

  ShopHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          if (_controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final header = _controller.header.value!;
          final sale = _controller.saleSection.value!;
          final newSec = _controller.newSection.value!;

          return SingleChildScrollView(
            child: Column(
              children: [
                BannerSection(
                  title: header.title,
                  backgroundImage: header.imageUrl,
                ),

                const SizedBox(height: 37),

                _buildSection(sale),

                const SizedBox(height: 40),

                _buildSection(newSec),

                const SizedBox(height: 40),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSection(FeedSection section) {
    return Column(
      children: [
        SectionHeader(
          title: section.title,
          subtitle: section.subtitle,
          onViewAll: () {},
        ),
        SizedBox(
          height: section.title == 'Sale' ? 300 : 180,
          child: ListView.builder(
            scrollDirection: section.title == 'Sale'
                ? Axis.horizontal
                : Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: section.items.length,
            itemBuilder: (context, index) {
              final Product p = section.items[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: ProductCard(
                  product: p,
                  onTap: () => Get.to(() => ProductDetailsPage(product: p)),
                  onFavorite: () {},
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
