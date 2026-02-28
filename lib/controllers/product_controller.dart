import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../utils/api_constants.dart';

class ProductController extends GetxController {
  var isLoading = true.obs;
  var products = <ProductModel>[].obs;
  var error = ''.obs;

  String categorySlug = '';
  String filterBy = 'category';

  void init({String slug = '', String by = 'category'}) {
    categorySlug = slug;
    filterBy = by;
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    error.value = '';

    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString('userId') ?? ApiConstants.userId;
      final token = prefs.getString('userToken') ?? ApiConstants.userToken;

      final response = await ApiService.getProducts(
        id,
        token,
        by: filterBy.isNotEmpty ? filterBy : 'category',
        value: categorySlug,
      );

      List<dynamic>? productList;

      if (response['products'] != null && response['products'] is List) {
        productList = response['products'];
      } else if (response['data'] != null && response['data'] is List) {
        productList = response['data'];
      } else if (response['newarrivals'] != null &&
          response['newarrivals'] is List) {
        productList = response['newarrivals'];
      }

      if (productList != null && productList.isNotEmpty) {
        products.value = productList
            .map((e) => ProductModel.fromJson(e))
            .toList();
      } else {
        products.value = [];
      }
    } catch (e) {
      error.value = 'Failed to load products';
      products.value = [];
    } finally {
      isLoading.value = false;
    }
  }
}
