import 'package:flutter/material.dart';
import '../models/product.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/product_card.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  String selectedSize = "Size";
  String selectedColor = "Black";

  final List<Product> recommendedProducts = [
    Product(
      id: '2',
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
      id: '3',
      brand: 'Mango Boy',
      name: 'T-Shirt Sailing',
      price: 10,
      imagePath: 'assets/images/new_product_1.jpg',
      rating: 4,
      reviewCount: 6,
      badge: 'NEW',
    ),
    Product(
      id: '4',
      brand: 'Mango Girl',
      name: 'T-Shirt Style',
      price: 11,
      imagePath: 'assets/images/new_product_2.jpg',
      rating: 3,
      reviewCount: 2,
      badge: 'NEW',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final List<String> sizes = ["Size", "XS", "S", "M", "L"];
    final List<String> colors = ["Black", "Pink", "White"];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(product.name, style: AppTextStyles.mediumBold),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 350,
            color: Colors.white,
            child: Image.asset(
              product.imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: selectedSize,
                        items: sizes
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (val) {
                          setState(() => selectedSize = val!);
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: selectedColor,
                        items: colors
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (val) {
                          setState(() => selectedColor = val!);
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(product.brand, style: AppTextStyles.mediumBold),
                    ),
                    Text(
                      "\$${product.discountPrice ?? product.price}",
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.favorite_border, color: AppColors.primaryRed),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  "Short black dress",
                  style: AppTextStyles.small.copyWith(color: AppColors.textGray),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    ...List.generate(
                      5,
                          (i) => const Icon(Icons.star, color: Colors.amber, size: 16),
                    ),
                    const SizedBox(width: 5),
                    Text('(${product.reviewCount})', style: AppTextStyles.small),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  "Short dress in soft cotton jersey with decorative buttons down the front and a wide, frill-trimmed neckline with concealed elastication. Elasticated seam under the bust and short puff sleeves with a small frill trim.",
                  style: AppTextStyles.small,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRed,
                    minimumSize: const Size(double.infinity, 54),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'ADD TO CART',
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                ),
                const SizedBox(height: 18),
                const Divider(),
                ListTile(
                  title: const Text('Shipping info', style: TextStyle(fontWeight: FontWeight.w500)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                ListTile(
                  title: const Text('Support', style: TextStyle(fontWeight: FontWeight.w500)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                const SizedBox(height: 18),
                Text('You can also like this', style: AppTextStyles.mediumBold),
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: recommendedProducts.length,
                    itemBuilder: (context, index) {
                      final recommendedProduct = recommendedProducts[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: SizedBox(
                          width: 140,
                          child: ProductCard(
                            product: recommendedProduct,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsPage(
                                    product: recommendedProduct,
                                  ),
                                ),
                              );
                            },
                            onFavorite: () {},
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
