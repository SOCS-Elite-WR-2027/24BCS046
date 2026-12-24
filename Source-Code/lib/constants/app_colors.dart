import 'package:material_ui/material_ui.dart';

/// Color palette for FurryFriends Adopt.
/// Warm, friendly animal-care colors with accessible contrast.
abstract final class AppColors {
  // Primary & Accent
  static const Color primary = Color(0xFFE06D44);
  static const Color primaryDark = Color(0xFFB84E29);
  static const Color primaryLight = Color(0xFFFFEFE9);

  static const Color secondary = Color(0xFF2D8A7B);
  static const Color secondaryLight = Color(0xFFE4F4F1);

  // Neutrals
  static const Color background = Color(0xFFFAF7F4);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3EEE9);
  static const Color border = Color(0xFFE5DDD5);

  // Text
  static const Color textPrimary = Color(0xFF1F2421);
  static const Color textSecondary = Color(0xFF5A625E);
  static const Color textMuted = Color(0xFF7D8580);

  // Semantic
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFED6C02);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFC62828);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color info = Color(0xFF0277BD);
  static const Color infoLight = Color(0xFFE1F5FE);
}
