import 'package:flutter/material.dart';
import 'package:laboratorul_unu/presentation/widgets/safe_network_image.dart';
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
    final bool isNetworkImage = backgroundImage.startsWith('http');

    return SizedBox(
      width: double.infinity,
      height: 200,
      child: Stack(
        children: [
          isNetworkImage
              ? SafeNetworkImage(
            url: backgroundImage,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          )
              : Image.asset(
            backgroundImage,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          CustomAppBar(title: title),
        ],
      ),
    );
  }
}
