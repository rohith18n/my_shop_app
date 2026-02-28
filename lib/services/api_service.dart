import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/api_constants.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final uri = Uri.parse(
      ApiConstants.login,
    ).replace(queryParameters: {'email_phone': email, 'password': password});

    try {
      final response = await http.post(uri);
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Failed to connect to server: \$e');
    }
  }

  static Future<Map<String, dynamic>> getHomeData(
    String id,
    String token,
  ) async {
    final uri = Uri.parse(
      ApiConstants.home,
    ).replace(queryParameters: {'id': id, 'token': token});

    try {
      final response = await http.post(uri);
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Failed to connect to server: \$e');
    }
  }

  static Future<Map<String, dynamic>> getProducts(
    String id,
    String token, {
    String by = 'category',
    String value = '',
  }) async {
    final uri = Uri.parse(ApiConstants.products).replace(
      queryParameters: {'id': id, 'token': token, 'by': by, 'value': value},
    );

    try {
      final response = await http.post(uri);
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Failed to fetch products: \$e');
    }
  }

  static Future<Map<String, dynamic>> getProductDetails(
    String id,
    String token,
    String productId, {
    String store = 'swan',
  }) async {
    // Note: URL structure has product ID in path based on the example: product-details/en/portable-rechargeable-fan-44
    // We'll replace the last part with productId if it's dynamic
    final uri = Uri.parse(
      '\${ApiConstants.productDetails}/\$productId',
    ).replace(queryParameters: {'id': id, 'token': token, 'store': store});

    try {
      final response = await http.post(uri);
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Failed to fetch product details: \$e');
    }
  }

  static Future<Map<String, dynamic>> addToCart(
    String id,
    String token,
    String slug,
    int quantity, {
    String store = 'swan',
  }) async {
    final uri = Uri.parse(ApiConstants.addToCart).replace(
      queryParameters: {
        'id': id,
        'token': token,
        'slug': slug,
        'quantity': quantity.toString(),
        'store': store,
      },
    );

    try {
      final response = await http.post(uri);
      return _processResponse(response);
    } catch (e) {
      throw ApiException('Failed to add to cart: \$e');
    }
  }

  static Map<String, dynamic> _processResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      try {
        final decoded = json.decode(response.body);
        return decoded is Map<String, dynamic> ? decoded : {'data': decoded};
      } catch (e) {
        throw ApiException('Failed to parse response');
      }
    } else {
      throw ApiException('Server error: \${response.statusCode}');
    }
  }
}
