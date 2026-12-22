import 'package:material_ui/material_ui.dart';

/// Material 3 light and dark themes for FurryFriends.
abstract final class AppTheme {
  static const Color seed = Color(0xFF2E7D6B);

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
    );
  }
}
