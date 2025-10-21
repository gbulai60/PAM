import 'package:flutter/material.dart';
import 'custom_app_bar.dart';

class BannerSection extends StatelessWidget {
  final String title;
  final String backgroundImage;

  const BannerSection({
    super.key,
    required this.title,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: CustomAppBar(title: title),
    );
  }
}
