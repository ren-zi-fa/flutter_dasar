import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget paling dasar.
final List<WidgetDemo> basicDemos = [
  WidgetDemo(
    name: 'Text',
    description:
        'Widget Text menampilkan teks. Gaya huruf diatur lewat properti style.',
    builder: () => const _TextDemo(),
  ),
  WidgetDemo(
    name: 'Icon',
    description:
        'Widget Icon menampilkan ikon Material. Ukuran & warna bisa diubah.',
    builder: () => const _IconDemo(),
  ),
  WidgetDemo(
    name: 'Image',
    description:
        'Widget Image menampilkan gambar. Contoh ini memuat dari jaringan dengan fallback bila gagal.',
    builder: () => const _ImageDemo(),
  ),
  WidgetDemo(
    name: 'Container',
    description:
        'Container membungkus child dengan ukuran, warna, border, dan bayangan.',
    builder: () => const _ContainerDemo(),
  ),
  WidgetDemo(
    name: 'Padding',
    description: 'Padding memberi jarak kosong di sekeliling child-nya.',
    builder: () => const _PaddingDemo(),
  ),
  WidgetDemo(
    name: 'Center',
    description: 'Center memusatkan child di tengah area yang tersedia.',
    builder: () => const _CenterDemo(),
  ),
];

class _TextDemo extends StatefulWidget {
  const _TextDemo();
  @override
  State<_TextDemo> createState() => _TextDemoState();
}

class _TextDemoState extends State<_TextDemo> {
  bool _tebal = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Halo Flutter!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: _tebal ? FontWeight.bold : FontWeight.normal,
            fontStyle: _tebal ? FontStyle.italic : FontStyle.normal,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Teks ini memakai style berbeda (ukuran & warna).',
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 16),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _tebal = !_tebal),
          icon: const Icon(Icons.format_bold),
          label: Text(_tebal ? 'Jadikan Normal' : 'Jadikan Tebal & Miring'),
        ),
      ],
    );
  }
}

class _IconDemo extends StatefulWidget {
  const _IconDemo();
  @override
  State<_IconDemo> createState() => _IconDemoState();
}

class _IconDemoState extends State<_IconDemo> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final List<(IconData, Color)> icons = [
      (Icons.favorite, Colors.red),
      (Icons.star, Colors.amber),
      (Icons.thumb_up, Colors.green),
    ];
    final (icon, color) = icons[_index];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon, size: 28, color: color),
            Icon(icon, size: 48, color: color),
            Icon(icon, size: 72, color: color),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _index = (_index + 1) % icons.length),
          icon: const Icon(Icons.swap_horiz),
          label: const Text('Ganti Ikon'),
        ),
      ],
    );
  }
}

class _ImageDemo extends StatefulWidget {
  const _ImageDemo();
  @override
  State<_ImageDemo> createState() => _ImageDemoState();
}

class _ImageDemoState extends State<_ImageDemo> {
  int _seed = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            'https://picsum.photos/seed/flutter$_seed/480/200',
            height: 180,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 180,
                color: Colors.grey.shade200,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              );
            },
            errorBuilder: (context, error, stack) => Container(
              height: 180,
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.broken_image,
                      size: 48, color: Colors.grey.shade500),
                  const SizedBox(height: 8),
                  Text('Gagal memuat gambar (offline?)',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _seed++),
          icon: const Icon(Icons.refresh),
          label: const Text('Muat Gambar Lain'),
        ),
      ],
    );
  }
}

class _ContainerDemo extends StatefulWidget {
  const _ContainerDemo();
  @override
  State<_ContainerDemo> createState() => _ContainerDemoState();
}

class _ContainerDemoState extends State<_ContainerDemo> {
  bool _bulat = false;
  Color _warna = Colors.indigo;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 160,
          height: 120,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _warna,
            borderRadius: BorderRadius.circular(_bulat ? 40 : 12),
            boxShadow: [
              BoxShadow(
                color: _warna.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Text(
            'Container',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () => setState(() => _bulat = !_bulat),
              child: Text(_bulat ? 'Sudut Tegak' : 'Sudut Bulat'),
            ),
            FilledButton.tonal(
              onPressed: () => setState(() {
                _warna =
                    _warna == Colors.indigo ? Colors.deepPurple : Colors.indigo;
              }),
              child: const Text('Ganti Warna'),
            ),
          ],
        ),
      ],
    );
  }
}

class _PaddingDemo extends StatefulWidget {
  const _PaddingDemo();
  @override
  State<_PaddingDemo> createState() => _PaddingDemoState();
}

class _PaddingDemoState extends State<_PaddingDemo> {
  double _pad = 16;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          color: Colors.grey.shade300,
          child: Padding(
            padding: EdgeInsets.all(_pad),
            child: Container(
              height: 80,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Padding ${_pad.round()} px',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _pad = _pad >= 32 ? 8 : _pad + 8),
          icon: const Icon(Icons.zoom_out_map),
          label: const Text('Ubah Padding'),
        ),
      ],
    );
  }
}

class _CenterDemo extends StatelessWidget {
  const _CenterDemo();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'Aku di tengah!',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
    );
  }
}
