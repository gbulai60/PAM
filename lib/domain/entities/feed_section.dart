import 'product.dart';

class FeedSection {
  final String title;
  final String subtitle;
  final List<Product> items;

  FeedSection({
    required this.title,
    required this.subtitle,
    required this.items,
  });
}
