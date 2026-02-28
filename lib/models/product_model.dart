import '../utils/api_constants.dart';

class CategoryModel {
  final String id;
  final String title;
  final String imageUrl;
  final String slug;

  CategoryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.slug = '',
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    // Real API returns: { "category": { "id": 32, "slug": "...", "image": "...", "name": "..." }, "subcategory": 3 }
    final cat = json['category'] as Map<String, dynamic>? ?? json;
    String image = cat['image'] ?? '';
    if (image.isNotEmpty && !image.startsWith('http')) {
      image = '${ApiConstants.imageBaseUrl}$image';
    }

    return CategoryModel(
      id: cat['id']?.toString() ?? '',
      title: cat['name'] ?? cat['title'] ?? 'Category',
      imageUrl: image,
      slug: cat['slug'] ?? '',
    );
  }
}

class ProductModel {
  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final double? originalPrice;
  final String description;
  final String slug;
  final String store;
  final String currencySymbol;

  ProductModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.originalPrice,
    required this.description,
    this.slug = '',
    this.store = '',
    this.currencySymbol = 'QAR',
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    String image = json['image'] ?? json['thumbnail'] ?? '';
    if (image.isNotEmpty && !image.startsWith('http')) {
      image = '${ApiConstants.imageBaseUrl}$image';
    }

    // Real API uses 'oldprice' (not 'original_price')
    double? oldPrice = double.tryParse(json['oldprice']?.toString() ?? '');
    double newPrice = double.tryParse(json['price']?.toString() ?? '0') ?? 0.0;

    // If oldprice == newprice, treat as no discount
    if (oldPrice != null && oldPrice == newPrice) oldPrice = null;

    return ProductModel(
      // Real API uses 'slug' as the unique identifier, fallback to id
      id: json['slug']?.toString() ?? json['id']?.toString() ?? '',
      title: json['name'] ?? json['title'] ?? 'Product',
      imageUrl: image,
      price: newPrice,
      originalPrice: oldPrice,
      description:
          json['description'] ??
          json['category'] ??
          json['manufacturer'] ??
          json['store'] ??
          '',
      slug: json['slug']?.toString() ?? '',
      store: json['storeslug']?.toString() ?? json['store']?.toString() ?? '',
      currencySymbol: json['symbol_left']?.toString() ?? '₹',
    );
  }
}
