import 'package:material_ui/material_ui.dart';

/// Menampilkan [SnackBar] secara cepat tanpa menumpuk dengan yang lama.
void showAppSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
}
