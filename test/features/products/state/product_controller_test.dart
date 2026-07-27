import 'package:flutter_test/flutter_test.dart';
import 'package:newnops/features/products/data/product_repository.dart';
import 'package:newnops/features/products/models/product.dart';
import 'package:newnops/features/products/state/product_controller.dart';

void main() {
  group('ProductController', () {
    late ProductController controller;

    setUp(() {
      controller = ProductController(repository: _FakeRepository());
    });

    test('loads products successfully', () async {
      await controller.loadProducts();

      expect(controller.status, ProductStatus.success);
      expect(controller.visibleProducts, hasLength(2));
    });

    test('filters product names using case-insensitive substrings', () async {
      await controller.loadProducts();

      controller.setSearchQuery('LaMp');

      expect(controller.visibleProducts.single.name, 'Desk Lamp');
    });

    test('toggles favourite state', () {
      expect(controller.isFavourite(1), isFalse);

      controller.toggleFavourite(1);
      expect(controller.isFavourite(1), isTrue);

      controller.toggleFavourite(1);
      expect(controller.isFavourite(1), isFalse);
    });
  });
}

class _FakeRepository implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async => const [
    Product(
      id: 1,
      name: 'Desk Lamp',
      description: 'A warm LED desk lamp.',
      category: 'home-decoration',
      price: 29.95,
      imageUrl: 'https://example.com/lamp.png',
    ),
    Product(
      id: 2,
      name: 'Wireless Headphones',
      description: 'Comfortable over-ear headphones.',
      category: 'mobile-accessories',
      price: 79.99,
      imageUrl: 'https://example.com/headphones.png',
    ),
  ];
}
