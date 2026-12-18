import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget animasi sederhana.
final List<WidgetDemo> animationDemos = [
  WidgetDemo(
    name: 'AnimatedContainer',
    description: 'Container yang menganimasikan perubahan propertinya.',
    builder: () => const _AnimatedContainerDemo(),
  ),
  WidgetDemo(
    name: 'AnimatedOpacity',
    description: 'Menganimasikan perubahan opacity (transparansi).',
    builder: () => const _AnimatedOpacityDemo(),
  ),
];

class _AnimatedContainerDemo extends StatefulWidget {
  const _AnimatedContainerDemo();
  @override
  State<_AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<_AnimatedContainerDemo> {
  bool _besar = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          width: _besar ? 220 : 100,
          height: _besar ? 160 : 80,
          decoration: BoxDecoration(
            color: _besar ? Colors.deepOrange : Colors.indigo,
            borderRadius: BorderRadius.circular(_besar ? 40 : 12),
          ),
          child: Center(
            child: Text(
              _besar ? 'Besar' : 'Kecil',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.tonal(
          onPressed: () => setState(() => _besar = !_besar),
          child: Text(_besar ? 'Perkecil' : 'Perbesar'),
        ),
      ],
    );
  }
}

class _AnimatedOpacityDemo extends StatefulWidget {
  const _AnimatedOpacityDemo();
  @override
  State<_AnimatedOpacityDemo> createState() => _AnimatedOpacityDemoState();
}

class _AnimatedOpacityDemoState extends State<_AnimatedOpacityDemo> {
  bool _terlihat = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: _terlihat ? 1 : 0.1,
          child: Container(
            width: 140,
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Opacity',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.tonal(
          onPressed: () => setState(() => _terlihat = !_terlihat),
          child: Text(_terlihat ? 'Samarkan' : 'Tampilkan'),
        ),
      ],
    );
  }
}
