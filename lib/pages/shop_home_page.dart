import 'package:flutter/material.dart';
import 'package:laboratorul_unu/pages/product_details_page.dart';
import '../models/product.dart';
import '../widgets/banner_section.dart';
import '../widgets/section_header.dart';
import '../widgets/product_card.dart';
import '../constants/colors.dart';

class ShopHomePage extends StatelessWidget {
  const ShopHomePage({super.key});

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
              _buildSaleSection(),
              const SizedBox(height: 40),
              _buildNewSection(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaleSection() {
    final saleProducts = _getSaleProducts();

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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsPage(product: saleProducts[index]),
                        ),
                      );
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

  Widget _buildNewSection() {
    return Column(
      children: [
        SectionHeader(
          title: 'New',
          subtitle: "You've never seen it before!",
          onViewAll: () {},
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _buildNewProductCard('assets/images/new_product_1.jpg'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildNewProductCard('assets/images/new_product_2.jpg'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNewProductCard(String imagePath) {
    return Container(
      height: 115,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(29),
            ),
            child: const Text(
              'NEW',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Product> _getSaleProducts() {
    return [
      Product(
        id: '1',
        brand: 'Dorothy Perkins',
        name: 'Evening Dress',
        price: 15,
        discountPrice: 12,
        imagePath: 'assets/images/product_1.jpg',
        rating: 5,
        reviewCount: 10,
        badge: '-20%',
      ),
      Product(
        id: '2',
        brand: 'Sitlly',
        name: 'Sport Dress',
        price: 22,
        discountPrice: 19,
        imagePath: 'assets/images/product_2.jpg',
        rating: 5,
        reviewCount: 10,
        badge: '-15%',
      ),
      Product(
        id: '3',
        brand: 'Dorothy Perkins',
        name: 'Sport Dress',
        price: 14,
        discountPrice: 12,
        imagePath: 'assets/images/product_3.jpg',
        rating: 5,
        reviewCount: 10,
        badge: '-20%',
      ),
    ];
  }
}
