import 'package:flutter/material.dart';
import '../models/product.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../pages/product_details_page.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
              () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsPage(product: product),
              ),
            );
          },
      child: Container(
        width: 148,
        height: 280,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildImageSection()),
            const SizedBox(height: 8),
            _buildRatingSection(),
            const SizedBox(height: 6),
            _buildBrandText(),
            const SizedBox(height: 5),
            _buildNameText(),
            const SizedBox(height: 4),
            _buildPriceSection(),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          child: Image.asset(
            product.imagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        if (product.badge != null) _buildBadge(),
        Positioned(
          bottom: 8,
          right: 8,
          child: _buildFavoriteButton(),
        ),
      ],
    );
  }

  Widget _buildBadge() {
    return Positioned(
      top: 8,
      left: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
        decoration: BoxDecoration(
          color: product.badge == 'NEW'
              ? AppColors.black
              : AppColors.primaryRed,
          borderRadius: BorderRadius.circular(29),
        ),
        child: Text(
          product.badge!,
          style: AppTextStyles.smallBold.copyWith(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: onFavorite,
        icon: const Icon(
          Icons.favorite_border,
          size: 18,
          color: AppColors.textGray,
        ),
      ),
    );
  }

  Widget _buildRatingSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          ...List.generate(
            5,
                (index) => Icon(
              index < product.rating.floor()
                  ? Icons.star
                  : Icons.star_border,
              size: 14,
              color: Colors.amber,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '(${product.reviewCount})',
            style: AppTextStyles.small.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        product.brand,
        style: AppTextStyles.small,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildNameText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        product.name,
        style: AppTextStyles.mediumBold,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildPriceSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          if (product.discountPrice != null) ...[
            Text(
              '\$${product.price.toStringAsFixed(0)}',
              style: AppTextStyles.small.copyWith(
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            '\$${(product.discountPrice ?? product.price).toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primaryRed,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
