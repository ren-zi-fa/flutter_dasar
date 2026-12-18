import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget untuk menangani gestur.
final List<WidgetDemo> gestureDemos = [
  WidgetDemo(
    name: 'GestureDetector',
    description: 'Mendeteksi tap, double-tap, dan long-press.',
    builder: () => const _GestureDetectorDemo(),
  ),
  WidgetDemo(
    name: 'InkWell',
    description: 'Area sentuh dengan efek riak (ripple) Material.',
    builder: () => const _InkWellDemo(),
  ),
];

class _GestureDetectorDemo extends StatefulWidget {
  const _GestureDetectorDemo();
  @override
  State<_GestureDetectorDemo> createState() => _GestureDetectorDemoState();
}

class _GestureDetectorDemoState extends State<_GestureDetectorDemo> {
  String _pesan = 'Coba tap / double-tap / long-press';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => setState(() => _pesan = 'Kamu tap!'),
          onDoubleTap: () => setState(() => _pesan = 'Kamu double-tap!'),
          onLongPress: () => setState(() => _pesan = 'Kamu long-press!'),
          child: Container(
            width: 200,
            height: 120,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.amber.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Sentuh aku',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(_pesan, textAlign: TextAlign.center),
      ],
    );
  }
}

class _InkWellDemo extends StatefulWidget {
  const _InkWellDemo();
  @override
  State<_InkWellDemo> createState() => _InkWellDemoState();
}

class _InkWellDemoState extends State<_InkWellDemo> {
  int _tap = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.teal,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => setState(() => _tap++),
            child: const SizedBox(
              width: 220,
              height: 80,
              child: Center(
                child: Text(
                  'Tap aku (ada efek riak)',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('Jumlah tap: $_tap'),
      ],
    );
  }
}
