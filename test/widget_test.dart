import 'package:flutter_test/flutter_test.dart';
import 'package:materisqflitedua/main.dart';

void main() {
  testWidgets('BarangPage loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Barang Home'), findsOneWidget);
  });
}
