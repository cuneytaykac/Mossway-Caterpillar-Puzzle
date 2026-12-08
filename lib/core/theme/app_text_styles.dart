import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Başlıklar Fraunces, metinler Nunito (tasarım sistemi: Tipografi).
abstract final class AppTextStyles {
  static final TextStyle display = GoogleFonts.fraunces(
    fontSize: 46, height: 50 / 46, fontWeight: FontWeight.w600, color: AppColors.title);

  static final TextStyle titleLarge = GoogleFonts.fraunces(
    fontSize: 38, height: 44 / 38, fontWeight: FontWeight.w600, color: AppColors.title);

  static final TextStyle titleMedium = GoogleFonts.fraunces(
    fontSize: 28, height: 34 / 28, fontWeight: FontWeight.w600, color: AppColors.ink);

  static final TextStyle plank = GoogleFonts.fraunces(
    fontSize: 23, height: 26 / 23, fontWeight: FontWeight.w600, color: AppColors.paper);

  static final TextStyle button = GoogleFonts.fraunces(
    fontSize: 27, height: 32 / 27, fontWeight: FontWeight.w600, color: AppColors.ink);

  static final TextStyle number = GoogleFonts.fraunces(
    fontSize: 17, height: 20 / 17, fontWeight: FontWeight.w600, color: AppColors.paper);

  static final TextStyle toast = GoogleFonts.fraunces(
    fontSize: 17, height: 22 / 17, fontWeight: FontWeight.w600, color: AppColors.ink);

  static final TextStyle bodyLarge = GoogleFonts.nunito(
    fontSize: 17, height: 24 / 17, fontWeight: FontWeight.w800, color: AppColors.ink);

  static final TextStyle body = GoogleFonts.nunito(
    fontSize: 16, height: 23 / 16, fontWeight: FontWeight.w700, color: AppColors.ink);

  static final TextStyle caption = GoogleFonts.nunito(
    fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w800, color: AppColors.inkMuted);

  static final TextStyle label = GoogleFonts.nunito(
    fontSize: 13, height: 16 / 13, fontWeight: FontWeight.w900, letterSpacing: 13 * 0.06,
    color: AppColors.ink);
}
