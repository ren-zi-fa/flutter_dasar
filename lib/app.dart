import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';

/// Titik masuk aplikasi: mendefinisikan tema Material 3 dan halaman utama.
class FlutterUiPlaygroundApp extends StatelessWidget {
  const FlutterUiPlaygroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Playground',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomeScreen(),
    );
  }
}
