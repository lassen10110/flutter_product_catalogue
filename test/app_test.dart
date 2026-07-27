import 'package:flutter_test/flutter_test.dart';
import 'package:newnops/app/app.dart';
import 'package:newnops/features/products/data/product_repository.dart';
import 'package:newnops/features/products/models/product.dart';

void main() {
  testWidgets('shows products in the catalogue', (tester) async {
    await tester.pumpWidget(ProductCatalogueApp(repository: _FakeRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Demo Product'), findsOneWidget);
    expect(find.text(r'$42.50'), findsOneWidget);
  });

  testWidgets('opens details and keeps favourite state in sync', (
    tester,
  ) async {
    await tester.pumpWidget(ProductCatalogueApp(repository: _FakeRepository()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Demo Product'));
    await tester.pumpAndSettle();

    expect(find.text('Product details'), findsOneWidget);
    expect(find.text('A product used by the widget test.'), findsOneWidget);
    expect(find.text('Test Products'), findsOneWidget);

    await tester.tap(find.byTooltip('Add to favourites'));
    await tester.pump();
    expect(find.byTooltip('Remove from favourites'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byTooltip('Remove from favourites'), findsOneWidget);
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
