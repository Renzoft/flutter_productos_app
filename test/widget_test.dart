import 'package:flutter_productos_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProductosApp());
    // Verify splash screen renders.
    expect(find.text('Productos App'), findsOneWidget);
  });
}
