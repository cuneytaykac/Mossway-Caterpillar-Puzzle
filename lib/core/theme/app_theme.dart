import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'mw_colors.dart';
import 'mw_text.dart';

abstract final class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: MwColors.leafGreen,
      brightness: Brightness.dark,
      surface: MwColors.forest,
      onSurface: MwColors.white,
      primary: MwColors.lime,
      onPrimary: MwColors.ink,
      secondary: MwColors.sun,
      onSecondary: MwColors.ink,
      error: MwColors.error,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MwColors.forest,
      textTheme: GoogleFonts.rubikTextTheme(ThemeData(brightness: Brightness.dark).textTheme),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: MwColors.cream,
        contentTextStyle: MwText.body(14, weight: FontWeight.w700, color: MwColors.ink),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: MwColors.ink, width: 2.5),
        ),
      ),
    );
  }
}
