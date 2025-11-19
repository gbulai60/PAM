import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../data/datasources/product_remote_data_source.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/repositories/product_repository.dart';
import '../controller/product_controller.dart';
import '../controller/product_details_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => http.Client());
    Get.lazyPut(() => ProductRemoteDataSource(Get.find()));
    Get.lazyPut<ProductRepository>(() => ProductRepositoryImpl(Get.find()));

    Get.lazyPut(() => ProductController());
    Get.lazyPut(() => ProductDetailsController());
  }
}
