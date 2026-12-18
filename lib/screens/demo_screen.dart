import 'package:material_ui/material_ui.dart';

import '../models/demo_category.dart';
import '../models/widget_demo.dart';

/// Halaman detail satu contoh widget: nama, penjelasan, dan contoh yang
/// bisa langsung dicoba.
class DemoScreen extends StatelessWidget {
  const DemoScreen({super.key, required this.category, required this.demo});

  final DemoCategory category;
  final WidgetDemo demo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(demo.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nama & penjelasan.
            Text(
              demo.name,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              demo.description,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
            ),
            const SizedBox(height: 20),

            // Contoh tampilan yang bisa dicoba.
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: demo.builder(),
              ),
            ),
            const SizedBox(height: 16),

            // Info kategori kecil.
            Row(
              children: [
                Icon(category.icon, size: 18, color: category.color),
                const SizedBox(width: 6),
                Text(
                  'Kategori: ${category.title}',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
