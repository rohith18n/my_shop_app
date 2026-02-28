import 'package:get/get.dart';
import '../models/product_model.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;

  int get totalItems => cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => cartItems.fold(
    0,
    (sum, item) => sum + (item.product.price * item.quantity),
  );

  void addToCart(ProductModel product, {int quantity = 1}) {
    var existingItem = cartItems.firstWhereOrNull(
      (item) => item.product.id == product.id,
    );
    if (existingItem != null) {
      existingItem.quantity += quantity;
      cartItems.refresh();
    } else {
      cartItems.add(CartItem(product: product, quantity: quantity));
    }
    // Get.snackbar(
    //   'Cart',
    //   '${product.title} added to cart',
    //   snackPosition: SnackPosition.BOTTOM,
    // );
  }

  void increaseQuantity(CartItem item) {
    item.quantity++;
    cartItems.refresh();
  }

  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
    } else {
      cartItems.remove(item);
    }
  }
}
