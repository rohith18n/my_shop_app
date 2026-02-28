import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../controllers/cart_controller.dart';
import '../utils/app_colors.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final slug = args?['slug'] as String? ?? '';
    final title = args?['title'] as String? ?? 'Products';

    // Initialize controller with slug from navigation args
    final productController = Get.put(
      ProductController()..init(slug: slug, by: 'category'),
      tag: slug.isNotEmpty ? slug : 'default',
    );

    // Ensuring CartController is available
    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController());
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.white,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        elevation: 1,
      ),
      body: Obx(() {
        if (productController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (productController.error.value.isNotEmpty &&
            productController.products.isEmpty) {
          return Center(
            child: Text(
              productController.error.value,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (productController.products.isEmpty) {
          return const Center(
            child: Text(
              'No products found',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65, // Adjusted for new card styling
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: productController.products.length,
          itemBuilder: (context, index) {
            final product = productController.products[index];
            return SizedBox(
              // Wrap in SizedBox as ProductCard has fixed width
              width: double.infinity,
              child: ProductCard(
                product: product,
                onTap: () =>
                    Get.toNamed('/product-details', arguments: product),
                onAddCart: () => Get.find<CartController>().addToCart(product),
              ),
            );
          },
        );
      }),
    );
  }
}
