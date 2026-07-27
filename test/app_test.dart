import 'package:flutter_test/flutter_test.dart';
import 'package:newnops/app/app.dart';
import 'package:newnops/features/products/data/product_repository.dart';
import 'package:newnops/features/products/models/product.dart';

void main() {
  testWidgets('shows the catalogue foundation screen', (tester) async {
    await tester.pumpWidget(ProductCatalogueApp(repository: _FakeRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Demo Product'), findsOneWidget);
    expect(find.text(r'$42.50'), findsOneWidget);
  });
}

class _FakeRepository implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async => const [
    Product(
      id: 1,
      name: 'Demo Product',
      description: 'A product used by the widget test.',
      category: 'test-products',
      price: 42.5,
      imageUrl: '',
    ),
  ];
}
