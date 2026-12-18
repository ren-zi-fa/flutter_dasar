import 'package:material_ui/material_ui.dart';

import '../demos/animation_demos.dart';
import '../demos/basic_demos.dart';
import '../demos/button_demos.dart';
import '../demos/dialog_demos.dart';
import '../demos/gesture_demos.dart';
import '../demos/input_demos.dart';
import '../demos/layout_demos.dart';
import '../demos/list_demos.dart';
import '../demos/material_demos.dart';
import '../demos/navigation_demos.dart';
import '../models/demo_category.dart';

/// Daftar lengkap semua kategori beserta contoh widget di dalamnya.
///
/// Menambah kategori atau contoh baru cukup dilakukan di sini
/// (atau di file demos/*.dart) tanpa menyentuh kode halaman.
final List<DemoCategory> demoCategories = [
  DemoCategory(
    title: 'Basic',
    icon: Icons.text_fields,
    color: Colors.blue,
    description: 'Widget paling dasar untuk menampilkan konten.',
    demos: basicDemos,
  ),
  DemoCategory(
    title: 'Layout',
    icon: Icons.view_quilt,
    color: Colors.purple,
    description: 'Widget untuk menyusun posisi dan ukuran child.',
    demos: layoutDemos,
  ),
  DemoCategory(
    title: 'Buttons',
    icon: Icons.smart_button,
    color: Colors.orange,
    description: 'Berbagai jenis tombol dan cara pakainya.',
    demos: buttonDemos,
  ),
  DemoCategory(
    title: 'Inputs',
    icon: Icons.input,
    color: Colors.teal,
    description: 'Widget untuk menerima masukan dari pengguna.',
    demos: inputDemos,
  ),
  DemoCategory(
    title: 'Lists',
    icon: Icons.list,
    color: Colors.green,
    description: 'Widget untuk menampilkan banyak data.',
    demos: listDemos,
  ),
  DemoCategory(
    title: 'Material',
    icon: Icons.layers,
    color: Colors.pink,
    description: 'Komponen Material yang sering dipakai.',
    demos: materialDemos,
  ),
  DemoCategory(
    title: 'Dialog',
    icon: Icons.forum,
    color: Colors.amber,
    description: 'Dialog, pesan, dan panel umpan balik.',
    demos: dialogDemos,
  ),
  DemoCategory(
    title: 'Navigation',
    icon: Icons.navigation,
    color: Colors.cyan,
    description: 'Berpindah halaman dan navigasi antar tab.',
    demos: navigationDemos,
  ),
  DemoCategory(
    title: 'Animation',
    icon: Icons.animation,
    color: Colors.deepOrange,
    description: 'Animasi sederhana tanpa package tambahan.',
    demos: animationDemos,
  ),
  DemoCategory(
    title: 'Gestures',
    icon: Icons.touch_app,
    color: Colors.brown,
    description: 'Menangani sentuhan dan gestur pengguna.',
    demos: gestureDemos,
  ),
];
