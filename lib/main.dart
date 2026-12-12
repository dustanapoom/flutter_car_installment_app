import 'package:material_ui/material_ui.dart';

import 'views/splashscreenui.dart';

void main() => runApp(const FlutterCarInstallmentApp());

class FlutterCarInstallmentApp extends StatelessWidget {
  const FlutterCarInstallmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorSchemeSeed: const Color(0xFF03192B),
      scaffoldBackgroundColor: const Color(0xFFFCF5FD),
      fontFamily: 'Kanit',
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'คำนวณงวดรถ',
      theme: theme,
      home: const Splashscreenui(),
    );
  }
}
