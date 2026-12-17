import 'package:flutter_test/flutter_test.dart';
import 'package:katalog/main.dart';

void main() {
  testWidgets('Product Catalog smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProductCatalogApp());

    expect(find.text('Product Catalog'), findsOneWidget);
  });
}
