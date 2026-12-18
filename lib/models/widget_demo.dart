import 'package:flutter/widgets.dart';

/// Menyimpan satu contoh widget yang bisa ditampilkan dan dicoba.
class WidgetDemo {
  const WidgetDemo({
    required this.name,
    required this.description,
    required this.builder,
  });

  /// Nama widget, misalnya "Text".
  final String name;

  /// Penjelasan singkat tentang kegunaan widget.
  final String description;

  /// Membangun contoh tampilan widget.
  ///
  /// Biasanya mengembalikan `StatefulWidget` agar interaksinya bisa
  /// langsung dicoba lewat tombol.
  final Widget Function() builder;
}
