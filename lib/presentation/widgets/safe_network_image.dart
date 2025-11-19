import 'package:flutter/material.dart';

class SafeNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const SafeNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: FadeInImage(
        width: width,
        height: height,
        fit: fit,
        placeholderFit: BoxFit.cover,
        placeholder: const AssetImage("assets/images/placeholder.jpg"),
        imageErrorBuilder: (context, error, stack) {
          return Image.asset(
            "assets/images/placeholder.jpg",
            width: width,
            height: height,
            fit: fit,
          );
        },
        image: NetworkImage(url),
      ),
    );

    return image;
  }
}
