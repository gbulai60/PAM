import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../domain/entities/product.dart';
import '../controller/product_details_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/safe_network_image.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    // Controller injectat din Binding
    final controller = Get.find<ProductDetailsController>();

    // Încarcă detaliile o singură dată
    controller.loadDetails();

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

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final details = controller.product.value;

        if (details == null) {
          return const Center(child: Text("Failed to load details"));
        }

        final sizes = details.sizes ?? [];
        final recommended = details.relatedProducts ?? [];

        String selectedSize = "";
        String selectedColor = "";

        return ListView(
          children: [
            // ---- IMAGE ----
            SafeNetworkImage(
              url: details.imageUrl,
              width: double.infinity,
              height: 350,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ---- SIZE + COLOR ----
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: null,
                          hint: const Text("Size"),
                          items: sizes
                              .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                              .toList(),
                          onChanged: (val) => selectedSize = val!,
                          decoration: const InputDecoration(
                            contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: null,
                          hint: const Text("Color"),
                          items: ["Black", "Beige"]
                              .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                              .toList(),
                          onChanged: (val) => selectedColor = val!,
                          decoration: const InputDecoration(
                            contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ---- BRAND + PRICE ----
                  Row(
                    children: [
                      Expanded(
                        child: Text(details.brand,
                            style: AppTextStyles.mediumBold),
                      ),
                      Text(
                        "\$${details.price}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.favorite_border,
                          color: AppColors.primaryRed),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // ---- RATING ----
                  Row(
                    children: [
                      ...List.generate(
                        5,
                            (i) => Icon(
                          i < details.rating.round()
                              ? Icons.star
                              : Icons.star_border,
                          size: 16,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '(${details.reviewCount})',
                        style: AppTextStyles.small,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ---- DESCRIPTION ----
                  if (details.description != null)
                    Text(details.description!, style: AppTextStyles.small),

                  const SizedBox(height: 24),

                  // ---- ADD TO CART ----
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      minimumSize: const Size(double.infinity, 54),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'ADD TO CART',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),
                  const Divider(),

                  // ---- SHIPPING ----
                  ListTile(
                    title: const Text(
                      'Shipping info',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),

                  const Divider(),

                  // ---- SUPPORT ----
                  ListTile(
                    title: const Text(
                      'Support',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                  ),

                  const Divider(),
                  const SizedBox(height: 18),

                  // ---- RECOMMENDED ----
                  if (recommended.isNotEmpty)
                    Text(
                      "You can also like this",
                      style: AppTextStyles.mediumBold,
                    ),

                  if (recommended.isNotEmpty)
                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        padding: const EdgeInsets.only(top: 12),
                        scrollDirection: Axis.horizontal,
                        itemCount: recommended.length,
                        itemBuilder: (context, index) {
                          final rec = recommended[index];

                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: SizedBox(
                              width: 140,
                              child: ProductCard(
                                product: rec,
                                onTap: () => Get.to(
                                      () => ProductDetailsPage(product: rec),
                                ),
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
        );
      }),
    );
  }
}
