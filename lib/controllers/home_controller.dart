import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../utils/api_constants.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var categories = <CategoryModel>[].obs;
  var featuredProducts = <ProductModel>[].obs;
  var bestSellingProducts = <ProductModel>[].obs;
  var bannerImages = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString('userId') ?? ApiConstants.userId;
      final token = prefs.getString('userToken') ?? ApiConstants.userToken;

      final response = await ApiService.getHomeData(id, token);

      // Parse categories — real API returns { "category": {...}, "subcategory": [...] }
      if (response['categories'] != null) {
        categories.value = (response['categories'] as List)
            .map((e) => CategoryModel.fromJson(e))
            .toList();
      }

      // Parse featured products from 'newarrivals'
      if (response['newarrivals'] != null &&
          (response['newarrivals'] as List).isNotEmpty) {
        featuredProducts.value = (response['newarrivals'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }

      // Parse best selling from 'best_seller'
      if (response['best_seller'] != null &&
          (response['best_seller'] as List).isNotEmpty) {
        bestSellingProducts.value = (response['best_seller'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }

      // If best seller empty, reuse newarrivals
      if (bestSellingProducts.isEmpty && featuredProducts.isNotEmpty) {
        bestSellingProducts.value = List.from(featuredProducts);
      }

      // Parse banners from 'banner1'
      if (response['banner1'] != null) {
        bannerImages.value = (response['banner1'] as List)
            .where((b) => (b['image'] ?? '').toString().isNotEmpty)
            .map((b) {
              final img = b['image'].toString();
              return img.startsWith('http')
                  ? img
                  : '${ApiConstants.imageBaseUrl}$img';
            })
            .toList();
      }

      if (bannerImages.isEmpty) bannerImages.value = [''];
    } catch (e) {
      // Silent failure — UI shows empty state
    } finally {
      isLoading.value = false;
    }
  }
}
