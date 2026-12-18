import 'package:material_ui/material_ui.dart';

import '../models/widget_demo.dart';

/// Contoh-contoh widget input (menerima masukan dari pengguna).
final List<WidgetDemo> inputDemos = [
  WidgetDemo(
    name: 'TextField',
    description: 'Kolom input teks satu baris (atau lebih).',
    builder: () => const _TextFieldDemo(),
  ),
  WidgetDemo(
    name: 'Checkbox',
    description: 'Kotak centang untuk memilih ya/tidak.',
    builder: () => const _CheckboxDemo(),
  ),
  WidgetDemo(
    name: 'Radio',
    description: 'Tombol pilihan untuk memilih satu dari beberapa opsi.',
    builder: () => const _RadioDemo(),
  ),
  WidgetDemo(
    name: 'Switch',
    description: 'Sakelar untuk mengaktifkan/menonaktifkan sesuatu.',
    builder: () => const _SwitchDemo(),
  ),
  WidgetDemo(
    name: 'Slider',
    description: 'Penggeser untuk memilih nilai dalam rentang tertentu.',
    builder: () => const _SliderDemo(),
  ),
  WidgetDemo(
    name: 'Dropdown',
    description: 'Menu tarik-turun untuk memilih satu nilai dari daftar.',
    builder: () => const _DropdownDemo(),
  ),
];

class _TextFieldDemo extends StatefulWidget {
  const _TextFieldDemo();
  @override
  State<_TextFieldDemo> createState() => _TextFieldDemoState();
}

class _TextFieldDemoState extends State<_TextFieldDemo> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: 'Nama',
            hintText: 'Ketik sesuatu...',
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Hasil: ${_controller.text.isEmpty ? '-' : _controller.text}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _CheckboxDemo extends StatefulWidget {
  const _CheckboxDemo();
  @override
  State<_CheckboxDemo> createState() => _CheckboxDemoState();
}

class _CheckboxDemoState extends State<_CheckboxDemo> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckboxListTile(
          value: _checked,
          onChanged: (v) => setState(() => _checked = v ?? false),
          title: const Text('Setuju dengan syarat & ketentuan'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        const SizedBox(height: 8),
        Text('Nilai: $_checked', style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _RadioDemo extends StatefulWidget {
  const _RadioDemo();
  @override
  State<_RadioDemo> createState() => _RadioDemoState();
}

class _RadioDemoState extends State<_RadioDemo> {
  String? _pilihan = 'Flutter';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RadioGroup<String>(
          groupValue: _pilihan,
          onChanged: (v) => setState(() => _pilihan = v),
          child: const Column(
            children: [
              RadioListTile<String>(value: 'Flutter', title: Text('Flutter')),
              RadioListTile<String>(
                  value: 'React Native', title: Text('React Native')),
              RadioListTile<String>(value: 'Native', title: Text('Native')),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text('Pilihan: $_pilihan',
            style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _SwitchDemo extends StatefulWidget {
  const _SwitchDemo();
  @override
  State<_SwitchDemo> createState() => _SwitchDemoState();
}

class _SwitchDemoState extends State<_SwitchDemo> {
  bool _aktif = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          value: _aktif,
          onChanged: (v) => setState(() => _aktif = v),
          title: const Text('Mode Gelap'),
          subtitle: Text(_aktif ? 'Aktif' : 'Nonaktif'),
          secondary: const Icon(Icons.dark_mode),
        ),
      ],
    );
  }
}

class _SliderDemo extends StatefulWidget {
  const _SliderDemo();
  @override
  State<_SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<_SliderDemo> {
  double _nilai = 40;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Slider(
          value: _nilai,
          min: 0,
          max: 100,
          divisions: 10,
          label: _nilai.round().toString(),
          onChanged: (v) => setState(() => _nilai = v),
        ),
        const SizedBox(height: 8),
        Text('Nilai: ${_nilai.round()}',
            style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _DropdownDemo extends StatefulWidget {
  const _DropdownDemo();
  @override
  State<_DropdownDemo> createState() => _DropdownDemoState();
}

class _DropdownDemoState extends State<_DropdownDemo> {
  String _buah = 'Apel';

  @override
  Widget build(BuildContext context) {
    const buah = ['Apel', 'Jeruk', 'Mangga', 'Pisang'];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButton<String>(
          value: _buah,
          isExpanded: true,
          items: [
            for (final b in buah)
              DropdownMenuItem(value: b, child: Text(b)),
          ],
          onChanged: (v) => setState(() => _buah = v!),
        ),
        const SizedBox(height: 8),
        Text('Pilihan: $_buah', style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
