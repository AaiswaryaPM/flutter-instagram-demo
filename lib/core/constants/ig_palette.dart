import 'package:material_ui/material_ui.dart';

/// Shared Instagram-inspired light-theme colors and borders used across
/// auth, navigation shell, and profile screens.
abstract final class IgPalette {
  // Brand & Accents
  static const Color igBlue = Color(0xFF0095F6);
  static const Color igLinkBlue = Color(0xFF00376B);
  static const Color igDanger = Color(0xFFED4956);

  // Surfaces & Borders
  static const Color background = Colors.white;
  static const Color fieldFill = Color(0xFFFAFAFA);
  static const Color pillFill = Color(0xFFEFEFEF);
  static const Color border = Color(0xFFDBDBDB);
  static const Color borderSubtle = Color(0xFFE5E5E5);
  static const Color borderFocused = Color(0xFF8E8E8E);
  static const Color placeholderIcon = Color(0xFFBDBDBD);

  // Typography & Icons
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Color(0xFF262626);
  static const Color textMuted = Color(0xFF737373);
  static const Color textSubtle = Color(0xFF8E8E8E);

  // Story Ring Gradient
  static const List<Color> storyGradient = [
    Color(0xFFF58529),
    Color(0xFFDD2A7B),
    Color(0xFF8134AF),
  ];
}
