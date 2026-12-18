import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';
import '../widgets/show_snack.dart';

/// Contoh-contoh widget tombol.
final List<WidgetDemo> buttonDemos = [
  WidgetDemo(
    name: 'ElevatedButton',
    description: 'Tombol dengan latar terisi warna (aksen utama).',
    builder: () => const _ElevatedButtonDemo(),
  ),
  WidgetDemo(
    name: 'TextButton',
    description: 'Tombol hanya teks, tanpa latar (aksi sekunder).',
    builder: () => const _TextButtonDemo(),
  ),
  WidgetDemo(
    name: 'OutlinedButton',
    description: 'Tombol dengan garis tepi (outline).',
    builder: () => const _OutlinedButtonDemo(),
  ),
  WidgetDemo(
    name: 'IconButton',
    description: 'Tombol berbentuk ikon, biasa dipakai di AppBar.',
    builder: () => const _IconButtonDemo(),
  ),
  WidgetDemo(
    name: 'FloatingActionButton',
    description: 'Tombol mengambang untuk aksi utama halaman.',
    builder: () => const _FabDemo(),
  ),
];

class _ElevatedButtonDemo extends StatelessWidget {
  const _ElevatedButtonDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () => showAppSnack(context, 'ElevatedButton ditekan'),
          child: const Text('Elevated'),
        ),
        ElevatedButton.icon(
          onPressed: () => showAppSnack(context, 'ElevatedButton.icon ditekan'),
          icon: const Icon(Icons.favorite),
          label: const Text('Dengan Ikon'),
        ),
        const ElevatedButton(
          onPressed: null,
          child: Text('Disabled'),
        ),
      ],
    );
  }
}

class _TextButtonDemo extends StatelessWidget {
  const _TextButtonDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TextButton(
          onPressed: () => showAppSnack(context, 'TextButton ditekan'),
          child: const Text('Text'),
        ),
        TextButton.icon(
          onPressed: () => showAppSnack(context, 'TextButton.icon ditekan'),
          icon: const Icon(Icons.info),
          label: const Text('Dengan Ikon'),
        ),
        const TextButton(
          onPressed: null,
          child: Text('Disabled'),
        ),
      ],
    );
  }
}

class _OutlinedButtonDemo extends StatelessWidget {
  const _OutlinedButtonDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton(
          onPressed: () => showAppSnack(context, 'OutlinedButton ditekan'),
          child: const Text('Outlined'),
        ),
        OutlinedButton.icon(
          onPressed: () => showAppSnack(context, 'OutlinedButton.icon ditekan'),
          icon: const Icon(Icons.add),
          label: const Text('Dengan Ikon'),
        ),
        const OutlinedButton(
          onPressed: null,
          child: Text('Disabled'),
        ),
      ],
    );
  }
}

class _IconButtonDemo extends StatelessWidget {
  const _IconButtonDemo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () => showAppSnack(context, 'IconButton home ditekan'),
          icon: const Icon(Icons.home),
          tooltip: 'Beranda',
        ),
        const SizedBox(width: 16),
        IconButton(
          onPressed: () => showAppSnack(context, 'IconButton favorit ditekan'),
          icon: const Icon(Icons.favorite, color: Colors.red),
          tooltip: 'Favorit',
        ),
        const SizedBox(width: 16),
        IconButton(
          onPressed: () => showAppSnack(context, 'IconButton hapus ditekan'),
          icon: const Icon(Icons.delete),
          tooltip: 'Hapus',
        ),
      ],
    );
  }
}

class _FabDemo extends StatelessWidget {
  const _FabDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        FloatingActionButton(
          onPressed: () => showAppSnack(context, 'FloatingActionButton ditekan'),
          child: const Icon(Icons.add),
        ),
        FloatingActionButton.extended(
          onPressed: () => showAppSnack(context, 'FAB extended ditekan'),
          icon: const Icon(Icons.edit),
          label: const Text('Extended'),
        ),
        FloatingActionButton.small(
          onPressed: () => showAppSnack(context, 'FAB kecil ditekan'),
          child: const Icon(Icons.check),
        ),
      ],
    );
  }
}
