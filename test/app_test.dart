import 'package:flutter_test/flutter_test.dart';
import 'package:newnops/app/app.dart';

void main() {
  testWidgets('shows the catalogue foundation screen', (tester) async {
    await tester.pumpWidget(const ProductCatalogueApp());

    expect(find.text('Product Catalogue'), findsOneWidget);
    expect(find.text('Catalogue foundation is ready'), findsOneWidget);
  });
}
