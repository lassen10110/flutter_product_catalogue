import 'package:flutter_test/flutter_test.dart';
import 'package:newnops/features/products/models/product.dart';

void main() {
  test('creates a product from API JSON', () {
    final product = Product.fromJson({
      'id': 7,
      'title': 'Desk Lamp',
      'description': 'A warm LED desk lamp.',
      'category': 'home-decoration',
      'price': 29.95,
      'thumbnail': 'https://example.com/lamp.png',
    });

    expect(product.id, 7);
    expect(product.name, 'Desk Lamp');
    expect(product.price, 29.95);
    expect(product.category, 'home-decoration');
  });
}
