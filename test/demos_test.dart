// Memastikan setiap demo widget dapat dirender tanpa error runtime
// (mis. overflow layout) di berbagai lebar layar.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_dasar/data/demo_catalog.dart';

void main() {
  testWidgets('Semua demo dirender tanpa error', (WidgetTester tester) async {
    for (final category in demoCategories) {
      for (final demo in category.demos) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: demo.builder(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(
          tester.takeException(),
          isNull,
          reason: 'Demo "${demo.name}" (${category.title}) gagal dirender',
        );
      }
    }
  });

  testWidgets('Semua demo dirender tanpa error di layar sempit',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final category in demoCategories) {
      for (final demo in category.demos) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: demo.builder(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(
          tester.takeException(),
          isNull,
          reason: 'Demo "${demo.name}" (${category.title}) gagal di layar sempit',
        );
      }
    }
  });
}
