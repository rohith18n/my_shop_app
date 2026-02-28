import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/home_controller.dart';
import '../controllers/cart_controller.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.put(HomeController());
    final CartController cartController = Get.put(CartController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.headerBackground,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: Image.asset(
              "assets/images/beautiful-unique-logo-design-ecommerce-retail-company_1287271-9935-removebg-preview 1.png",
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('isLoggedIn', false);
              Get.offAllNamed('/login');
            },
          ),
        ],
      ),
      body: Obx(() {
        if (homeController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Promotional Banner Carousel
              SizedBox(
                height: 250,
                child: PageView(
                  children: [
                    _buildBannerCard(),
                    _buildBannerCard(
                      title: 'Fresh Fruits Arrivals',
                      subtitle: 'Up to 20% Off',
                      bgColor1: const Color(0xFF4CAF50),
                      bgColor2: const Color(0xFF81C784),
                    ),
                    _buildBannerCard(
                      title: 'Organic Dairy Products',
                      subtitle: 'Special Weekend Deal',
                      bgColor1: const Color(0xFF2196F3),
                      bgColor2: const Color(0xFF64B5F6),
                    ),
                  ],
                ),
              ),

              // Categories Section
              _buildSectionHeader('Categories', () => Get.toNamed('/products')),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: homeController.categories.length,
                  itemBuilder: (context, index) {
                    final category = homeController.categories[index];
                    return GestureDetector(
                      onTap: () => Get.toNamed(
                        '/products',
                        arguments: {
                          'slug': category.slug,
                          'title': category.title,
                        },
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          children: [
                            ClipOval(
                              child: Image.network(
                                category.imageUrl,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 70,
                                  height: 70,
                                  color: AppColors.textFieldBorder,
                                  child: const Center(
                                    child: Icon(
                                      Icons.image,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 80,
                              child: Text(
                                category.title,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Featured Products Section
              _buildSectionHeader(
                'Featured Products',
                () => Get.toNamed('/products'),
              ),
              SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: homeController.featuredProducts.length,
                  itemBuilder: (context, index) {
                    final product = homeController.featuredProducts[index];
                    return ProductCard(
                      product: product,
                      onTap: () =>
                          Get.toNamed('/product-details', arguments: product),
                      onAddCart: () => cartController.addToCart(product),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Daily Best Selling Section
              _buildSectionHeader(
                'Daily Best Selling',
                () => Get.toNamed('/products'),
              ),
              SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: homeController.bestSellingProducts.length,
                  itemBuilder: (context, index) {
                    final product = homeController.bestSellingProducts[index];
                    return ProductCard(
                      product: product,
                      onTap: () =>
                          Get.toNamed('/product-details', arguments: product),
                      onAddCart: () => cartController.addToCart(product),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          if (index == 2) {
            // Get.toNamed('/cart'); // Placeholder for cart navigaton
          }
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onSeeAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontFamily: 'Lufga',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          Row(
            children: [
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Icon(Icons.chevron_left, color: AppColors.textPrimary),
                ),
              ),
              InkWell(
                onTap: onSeeAll,
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBannerCard({
    String title = 'Go Natural with\nUnpolished Grains',
    String subtitle = 'Hurry Up! Get 10% Off',
    Color bgColor1 = const Color(0xFFFF8126),
    Color bgColor2 = const Color(0xFFFFB67A),
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [bgColor1, bgColor2]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(
                'assets/images/image 742.png',
                width: 250,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image, size: 50, color: Colors.white54),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: bgColor1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text('Shop Now', style: TextStyle(color: bgColor1)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
