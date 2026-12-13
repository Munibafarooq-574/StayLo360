import 'package:material_ui/material_ui.dart';

const forest = Color(0xFF123C33);
const gold = Color(0xFFD6A44C);
const mist = Color(0xFFF7F8F4);
const ink = Color(0xFF1C2926);
const muted = Color(0xFF687D71);
const sage = Color(0xFFE4EEE3);
const warm = Color(0xFFF1C879);
const validationError = Color(0xFFB42318);
const validationSuccess = Color(0xFF226B4A);
const assets = 'assets/images/';
ThemeData stayLoTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: forest, primary: forest, secondary: gold, surface: mist);
  return ThemeData(useMaterial3: true, colorScheme: scheme, scaffoldBackgroundColor: mist,
    fontFamily: 'Roboto',
    inputDecorationTheme: InputDecorationTheme(
      isDense: true, filled: true, fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD7E0D6))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD7E0D6))),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: gold, width: 2)),
      hintStyle: const TextStyle(color: Color(0xFF88988E), fontSize: 13),
    ),
  );
}
