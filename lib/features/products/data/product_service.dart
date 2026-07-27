import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  ProductService({http.Client? client}) : _client = client ?? http.Client();

  static final Uri _productsUri = Uri.https('dummyjson.com', '/products', {
    'limit': '30',
  });

  final http.Client _client;

  Future<List<Product>> fetchProducts() async {
    final response = await _client
        .get(_productsUri)
        .timeout(const Duration(seconds: 12));

    if (response.statusCode != 200) {
      throw ProductServiceException(
        'The server returned status ${response.statusCode}.',
      );
    }

    try {
      final payload = jsonDecode(response.body) as Map<String, dynamic>;
      final products = payload['products'] as List<dynamic>;

      return products
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList(growable: false);
    } on FormatException catch (error) {
      throw ProductServiceException('The product response was invalid.', error);
    } on TypeError catch (error) {
      throw ProductServiceException('The product response was invalid.', error);
    }
  }
}

class ProductServiceException implements Exception {
  const ProductServiceException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}
