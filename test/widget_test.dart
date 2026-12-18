// Smoke test untuk Flutter UI Playground.
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_dasar/app.dart';

void main() {
  testWidgets('Menampilkan judul aplikasi', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterUiPlaygroundApp());
    expect(find.text('Flutter UI Playground'), findsOneWidget);
  });

  testWidgets('Menampilkan kartu kategori', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterUiPlaygroundApp());
    expect(find.text('Basic'), findsOneWidget);
    expect(find.text('Layout'), findsOneWidget);
    expect(find.text('Buttons'), findsOneWidget);
  });
}
