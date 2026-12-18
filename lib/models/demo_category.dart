import 'package:flutter/widgets.dart';

import 'widget_demo.dart';

/// Mengelompokkan beberapa contoh widget ke dalam satu kategori.
class DemoCategory {
  const DemoCategory({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.demos,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final List<WidgetDemo> demos;
}
