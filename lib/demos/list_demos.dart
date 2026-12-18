import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';
import '../widgets/show_snack.dart';

/// Contoh-contoh widget daftar.
final List<WidgetDemo> listDemos = [
  WidgetDemo(
    name: 'ListView',
    description: 'Daftar gulir (vertikal/horizontal) untuk banyak item.',
    builder: () => const _ListViewDemo(),
  ),
  WidgetDemo(
    name: 'GridView',
    description: 'Susunan item dalam bentuk kisi (grid).',
    builder: () => const _GridViewDemo(),
  ),
  WidgetDemo(
    name: 'ListTile',
    description: 'Baris siap pakai dengan leading, title, subtitle, trailing.',
    builder: () => const _ListTileDemo(),
  ),
];

class _ListViewDemo extends StatelessWidget {
  const _ListViewDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 90,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (var i = 1; i <= 8; i++)
                Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.primaries[i % Colors.primaries.length]
                        .shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Item $i',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text('ListView horizontal (geser ke samping)',
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _GridViewDemo extends StatelessWidget {
  const _GridViewDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: [
          for (var i = 1; i <= 9; i++)
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.primaries[i % Colors.primaries.length].shade400,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$i',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}

class _ListTileDemo extends StatelessWidget {
  const _ListTileDemo();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: const Text('Rizki'),
            subtitle: const Text('rizki@example.com'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showAppSnack(context, 'ListTile pertama ditekan'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.settings)),
            title: const Text('Pengaturan'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showAppSnack(context, 'ListTile kedua ditekan'),
          ),
        ],
      ),
    );
  }
}
