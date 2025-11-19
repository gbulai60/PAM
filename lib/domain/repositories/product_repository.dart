import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getFeed();
  Future<Product> getProductDetails();
}
