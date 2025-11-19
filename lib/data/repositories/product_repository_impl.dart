import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;

  ProductRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getFeed() async {
    return await remote.getFeed();
  }

  @override
  Future<Product> getProductDetails() async {
    return await remote.getDetails();
  }
}
