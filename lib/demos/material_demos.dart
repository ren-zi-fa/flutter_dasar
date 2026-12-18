import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';
import '../widgets/show_snack.dart';

/// Contoh-contoh widget Material.
final List<WidgetDemo> materialDemos = [
  WidgetDemo(
    name: 'Card',
    description: 'Panel dengan elevasi & sudut membulat untuk konten.',
    builder: () => const _CardDemo(),
  ),
  WidgetDemo(
    name: 'AppBar',
    description: 'Bar judul di atas halaman, bisa berisi aksi.',
    builder: () => const _AppBarDemo(),
  ),
  WidgetDemo(
    name: 'Drawer',
    description: 'Panel samping yang bisa dibuka-tutup.',
    builder: () => const _DrawerDemo(),
  ),
  WidgetDemo(
    name: 'TabBar',
    description: 'Tab untuk berpindah antar halaman dalam satu layar.',
    builder: () => const _TabBarDemo(),
  ),
  WidgetDemo(
    name: 'Chip',
    description: 'Label kecil untuk kategori, filter, atau aksi.',
    builder: () => const _ChipDemo(),
  ),
  WidgetDemo(
    name: 'Badge',
    description: 'Penanda jumlah (mis. notifikasi) di atas ikon.',
    builder: () => const _BadgeDemo(),
  ),
];

class _CardDemo extends StatelessWidget {
  const _CardDemo();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.account_balance, size: 40),
            const SizedBox(height: 8),
            const Text('Ini Card',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(
              'Card membungkus konten dengan elevasi & sudut membulat.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBarDemo extends StatelessWidget {
  const _AppBarDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.menu),
          title: const Text('Judul AppBar'),
          actions: const [
            Icon(Icons.search),
            SizedBox(width: 12),
            Icon(Icons.more_vert),
          ],
        ),
        body: const Center(child: Text('Konten halaman')),
      ),
    );
  }
}

class _DrawerDemo extends StatelessWidget {
  const _DrawerDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text('Menu',
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Beranda'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Pengaturan'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
        body: Center(
          child: Builder(
            builder: (ctx) => FilledButton.tonalIcon(
              onPressed: () => Scaffold.of(ctx).openDrawer(),
              icon: const Icon(Icons.menu),
              label: const Text('Buka Drawer'),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabBarDemo extends StatelessWidget {
  const _TabBarDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text('TabBar'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.chat), text: 'Chat'),
                Tab(icon: Icon(Icons.call), text: 'Panggilan'),
                Tab(icon: Icon(Icons.people), text: 'Kontak'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              Center(child: Text('Tab Chat')),
              Center(child: Text('Tab Panggilan')),
              Center(child: Text('Tab Kontak')),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipDemo extends StatefulWidget {
  const _ChipDemo();
  @override
  State<_ChipDemo> createState() => _ChipDemoState();
}

class _ChipDemoState extends State<_ChipDemo> {
  bool _filter = false;
  bool _choice = false;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        const Chip(
          avatar: CircleAvatar(child: Text('R')),
          label: Text('Chip'),
        ),
        ActionChip(
          label: const Text('Action'),
          onPressed: () => showAppSnack(context, 'ActionChip ditekan'),
        ),
        FilterChip(
          label: const Text('Filter'),
          selected: _filter,
          onSelected: (v) => setState(() => _filter = v),
        ),
        ChoiceChip(
          label: const Text('Pilihan'),
          selected: _choice,
          onSelected: (v) => setState(() => _choice = v),
        ),
        const InputChip(label: Text('Input')),
      ],
    );
  }
}

class _BadgeDemo extends StatefulWidget {
  const _BadgeDemo();
  @override
  State<_BadgeDemo> createState() => _BadgeDemoState();
}

class _BadgeDemoState extends State<_BadgeDemo> {
  int _count = 3;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 24,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Badge(
          label: Text('$_count'),
          child: const Icon(Icons.notifications, size: 40),
        ),
        const Badge(
          label: Text('Baru'),
          backgroundColor: Colors.green,
          child: Icon(Icons.mail, size: 40),
        ),
        FilledButton.tonal(
          onPressed: () => setState(() => _count++),
          child: const Text('Tambah Notifikasi'),
        ),
      ],
    );
  }
}
