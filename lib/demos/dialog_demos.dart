import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';
import '../widgets/show_snack.dart';

/// Contoh-contoh widget dialog & umpan balik.
final List<WidgetDemo> dialogDemos = [
  WidgetDemo(
    name: 'AlertDialog',
    description: 'Dialog modal untuk konfirmasi atau informasi.',
    builder: () => const _AlertDialogDemo(),
  ),
  WidgetDemo(
    name: 'SnackBar',
    description: 'Pesan singkat yang muncul di bagian bawah layar.',
    builder: () => const _SnackBarDemo(),
  ),
  WidgetDemo(
    name: 'BottomSheet',
    description: 'Panel yang muncul dari bawah layar.',
    builder: () => const _BottomSheetDemo(),
  ),
];

class _AlertDialogDemo extends StatelessWidget {
  const _AlertDialogDemo();

  Future<void> _tampilkan(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.info),
        title: const Text('Hapus data?'),
        content: const Text('Tindakan ini tidak bisa dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton.icon(
        onPressed: () => _tampilkan(context),
        icon: const Icon(Icons.open_in_new),
        label: const Text('Tampilkan AlertDialog'),
      ),
    );
  }
}

class _SnackBarDemo extends StatelessWidget {
  const _SnackBarDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        FilledButton(
          onPressed: () => showAppSnack(context, 'Ini SnackBar biasa'),
          child: const Text('SnackBar Biasa'),
        ),
        FilledButton.tonal(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Tugas selesai'),
                action: SnackBarAction(
                  label: 'BATALKAN',
                  onPressed: () {},
                ),
              ),
            );
          },
          child: const Text('SnackBar + Aksi'),
        ),
      ],
    );
  }
}

class _BottomSheetDemo extends StatelessWidget {
  const _BottomSheetDemo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton.icon(
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            builder: (context) => Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.cloud_download,
                      size: 48, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 12),
                  const Text('Ini Modal BottomSheet',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    'Geser ke bawah untuk menutup.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          );
        },
        icon: const Icon(Icons.vertical_align_bottom),
        label: const Text('Tampilkan BottomSheet'),
      ),
    );
  }
}
