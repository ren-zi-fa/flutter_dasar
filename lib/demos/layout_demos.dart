import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget layout (mengatur posisi & ukuran child).
final List<WidgetDemo> layoutDemos = [
  WidgetDemo(
    name: 'Row',
    description: 'Row menyusun child secara horizontal (kiri ke kanan).',
    builder: () => const _RowDemo(),
  ),
  WidgetDemo(
    name: 'Column',
    description: 'Column menyusun child secara vertikal (atas ke bawah).',
    builder: () => const _ColumnDemo(),
  ),
  WidgetDemo(
    name: 'Stack',
    description: 'Stack menumpuk child di atas satu sama lain.',
    builder: () => const _StackDemo(),
  ),
  WidgetDemo(
    name: 'Wrap',
    description: 'Wrap memindah child ke baris berikutnya jika tidak muat.',
    builder: () => const _WrapDemo(),
  ),
  WidgetDemo(
    name: 'Expanded',
    description: 'Expanded membuat child mengisi sisa ruang sesuai flex.',
    builder: () => const _ExpandedDemo(),
  ),
  WidgetDemo(
    name: 'Flexible',
    description: 'Flexible membuat child fleksibel, tapi tidak memaksa penuh.',
    builder: () => const _FlexibleDemo(),
  ),
];

/// Kotak kecil berlabel untuk demo Row/Column/Wrap.
class _Box extends StatelessWidget {
  const _Box(this.label, this.color, {this.size = 48});
  final String label;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// Kotak yang mengisi penuh area parent-nya (untuk Expanded/Flexible).
class _FillBox extends StatelessWidget {
  const _FillBox(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: FittedBox(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _RowDemo extends StatefulWidget {
  const _RowDemo();
  @override
  State<_RowDemo> createState() => _RowDemoState();
}

class _RowDemoState extends State<_RowDemo> {
  int _i = 0;
  static const _alignments = [
    MainAxisAlignment.start,
    MainAxisAlignment.center,
    MainAxisAlignment.end,
    MainAxisAlignment.spaceBetween,
    MainAxisAlignment.spaceAround,
    MainAxisAlignment.spaceEvenly,
  ];
  static const _names = [
    'start',
    'center',
    'end',
    'spaceBetween',
    'spaceAround',
    'spaceEvenly',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 100,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: _alignments[_i],
            children: const [
              _Box('1', Colors.indigo),
              _Box('2', Colors.teal),
              _Box('3', Colors.orange),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text('mainAxisAlignment: ${_names[_i]}',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _i = (_i + 1) % _alignments.length),
          icon: const Icon(Icons.horizontal_rule),
          label: const Text('Ubah Alignment'),
        ),
      ],
    );
  }
}

class _ColumnDemo extends StatefulWidget {
  const _ColumnDemo();
  @override
  State<_ColumnDemo> createState() => _ColumnDemoState();
}

class _ColumnDemoState extends State<_ColumnDemo> {
  int _i = 0;
  static const _alignments = [
    MainAxisAlignment.start,
    MainAxisAlignment.center,
    MainAxisAlignment.end,
    MainAxisAlignment.spaceBetween,
    MainAxisAlignment.spaceAround,
    MainAxisAlignment.spaceEvenly,
  ];
  static const _names = [
    'start',
    'center',
    'end',
    'spaceBetween',
    'spaceAround',
    'spaceEvenly',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 180,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: _alignments[_i],
            children: const [
              _Box('1', Colors.purple, size: 40),
              _Box('2', Colors.pink, size: 40),
              _Box('3', Colors.cyan, size: 40),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text('mainAxisAlignment: ${_names[_i]}',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        FilledButton.tonalIcon(
          onPressed: () => setState(() => _i = (_i + 1) % _alignments.length),
          icon: const Icon(Icons.vertical_align_center),
          label: const Text('Ubah Alignment'),
        ),
      ],
    );
  }
}

class _StackDemo extends StatelessWidget {
  const _StackDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      width: double.infinity,
      child: Stack(
        children: [
          // Lapisan dasar.
          Container(
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.indigo.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const Positioned(
            top: 8,
            left: 8,
            child: _CircleBadge('A', Colors.indigo),
          ),
          const Positioned(
            top: 56,
            right: 8,
            child: _CircleBadge('B', Colors.teal),
          ),
          const Positioned(
            bottom: 8,
            left: 100,
            child: _CircleBadge('C', Colors.deepOrange),
          ),
          const Center(
            child: Text('Stack',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
        ],
      ),
    );
  }
}

class _CircleBadge extends StatelessWidget {
  const _CircleBadge(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: color,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _WrapDemo extends StatelessWidget {
  const _WrapDemo();

  @override
  Widget build(BuildContext context) {
    const items = [
      'Flutter',
      'Dart',
      'Widget',
      'Material 3',
      'Row',
      'Column',
      'Stack',
      'State',
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final item in items) Chip(label: Text(item))],
    );
  }
}

class _ExpandedDemo extends StatelessWidget {
  const _ExpandedDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(
          height: 64,
          child: Row(
            children: [
              Expanded(flex: 2, child: _FillBox('flex: 2', Colors.indigo)),
              Expanded(flex: 1, child: _FillBox('flex: 1', Colors.teal)),
              Expanded(flex: 3, child: _FillBox('flex: 3', Colors.deepOrange)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('Expanded membagi sisa ruang sesuai nilai flex.',
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _FlexibleDemo extends StatelessWidget {
  const _FlexibleDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(
          height: 64,
          child: Row(
            children: [
              _FixedBox('100', Colors.grey),
              Flexible(
                child: _FillBox('Flexible (mengisi jika ada sisa)', Colors.teal),
              ),
              _FixedBox('100', Colors.grey),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('Flexible membolehkan child menyusut/mengisi tanpa memaksa penuh.',
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _FixedBox extends StatelessWidget {
  const _FixedBox(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      alignment: Alignment.center,
      color: color,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
