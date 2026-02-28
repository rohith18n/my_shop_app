class ApiConstants {
  static const String baseUrl = 'https://sungod.demospro2023.in.net/api';
  static const String imageBaseUrl =
      'https://sungod.demospro2023.in.net/images/product/';

  // Credentials from Postman collection variables
  static const String userId = 'xWO';
  static const String userToken = 'ah5Ddu3QeQmNmIlDEF4fdIzNYaGxPrxqoK29Jsnh';

  // Endpoints
  static const String login = '$baseUrl/login';
  static const String home = '$baseUrl/home/en';
  static const String products = '$baseUrl/products/en';
  static const String productDetails = '$baseUrl/product-details/en';
  static const String addToCart = '$baseUrl/cart/add/en';
}
