import 'package:material_ui/material_ui.dart';

import '../models/demo_category.dart';
import 'demo_screen.dart';

/// Menampilkan daftar contoh widget di dalam satu kategori.
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});

  final DemoCategory category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: category.demos.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final demo = category.demos[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: category.color.withValues(alpha: 0.15),
                child: Icon(category.icon, color: category.color, size: 20),
              ),
              title: Text(
                demo.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                demo.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      DemoScreen(category: category, demo: demo),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
