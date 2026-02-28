import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../utils/api_constants.dart';

class ProductDetailsController extends GetxController {
  late ProductModel product;
  var isLoading = false.obs;
  var relatedProducts = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as ProductModel;
    fetchProductDetails();
  }

  Future<void> fetchProductDetails() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString('userId') ?? ApiConstants.userId;
      final token = prefs.getString('userToken') ?? ApiConstants.userToken;

      final response = await ApiService.getProductDetails(
        id,
        token,
        product.slug.isNotEmpty ? product.slug : product.id,
        store: product.store.isNotEmpty ? product.store : 'swan',
      );

      List<dynamic>? related;
      if (response['related_products'] != null) {
        related = response['related_products'];
      } else if (response['relatedproducts'] != null) {
        related = response['relatedproducts'];
      } else if (response['newarrivals'] != null) {
        related = response['newarrivals'];
      }

      if (related != null && related.isNotEmpty) {
        relatedProducts.value = related
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      // Silently ignore — main product info was passed via navigation
    } finally {
      isLoading.value = false;
    }
  }
}
