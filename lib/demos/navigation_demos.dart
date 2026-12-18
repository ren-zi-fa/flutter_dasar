import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget navigasi.
final List<WidgetDemo> navigationDemos = [
  WidgetDemo(
    name: 'Navigator',
    description: 'Berpindah halaman dengan Navigator.push/pop.',
    builder: () => const _NavigatorDemo(),
  ),
  WidgetDemo(
    name: 'NavigationBar',
    description: 'Bar navigasi bawah (Material 3) untuk berpindah tab.',
    builder: () => const _NavigationBarDemo(),
  ),
];

class _NavigatorDemo extends StatelessWidget {
  const _NavigatorDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Gunakan Navigator.push untuk membuka halaman baru.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const _DetailPage()),
            );
          },
          icon: const Icon(Icons.arrow_forward),
          label: const Text('Buka Halaman Baru'),
        ),
      ],
    );
  }
}

class _DetailPage extends StatelessWidget {
  const _DetailPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Detail')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini halaman baru hasil Navigator.push'),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali (pop)'),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationBarDemo extends StatefulWidget {
  const _NavigationBarDemo();
  @override
  State<_NavigationBarDemo> createState() => _NavigationBarDemoState();
}

class _NavigationBarDemoState extends State<_NavigationBarDemo> {
  int _index = 0;
  static const _pages = ['Beranda', 'Cari', 'Profil'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Scaffold(
        body: Center(
          child: Text(
            'Halaman: ${_pages[_index]}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search),
              label: 'Cari',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
