import 'package:material_ui/material_ui.dart';

import '../data/demo_catalog.dart';
import '../widgets/category_card.dart';
import 'category_screen.dart';

/// Halaman utama: menampilkan navigasi kategori secara responsif.
///
/// Di layar sempit kartu tersusun 1 kolom, di layar lebar jadi 2-4 kolom.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  int _columnCount(double width) {
    if (width >= 1100) return 4;
    if (width >= 720) return 3;
    if (width >= 480) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter UI Playground'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = _columnCount(constraints.maxWidth);
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              // Rasio tinggi:lebar kartu. Kolom tunggal memakai kartu lebih pendek.
              childAspectRatio: columns == 1 ? 1.8 : 1.15,
            ),
            itemCount: demoCategories.length,
            itemBuilder: (context, index) {
              final category = demoCategories[index];
              return CategoryCard(
                category: category,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CategoryScreen(category: category),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
