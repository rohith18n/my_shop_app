import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/cart_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyShopApp(isLoggedIn: isLoggedIn));
}

class MyShopApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyShopApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'My Shop App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Lufga',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF873600)),
        useMaterial3: true,
      ),
      initialRoute: isLoggedIn ? '/home' : '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/products', page: () => ProductListScreen()),
        GetPage(name: '/product-details', page: () => ProductDetailsScreen()),
        GetPage(name: '/cart', page: () => const CartScreen()),
      ],
    );
  }
}
