import 'package:get/get.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductDetailsController extends GetxController {
  final ProductRepository repository = Get.find();

  var isLoading = false.obs;
  var product = Rxn<Product>();

  Future<void> loadDetails() async {
    try {
      isLoading.value = true;
      final details = await repository.getProductDetails();
      product.value = details;
    } finally {
      isLoading.value = false;
    }
  }
}
