import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';

import 'mw_colors.dart';

/// Başlıklar Lilita One, metinler Rubik.
abstract final class MwText {
  static TextStyle display(double size, {Color color = MwColors.white}) =>
      GoogleFonts.lilitaOne(fontSize: size, height: 1, color: color);

  static TextStyle body(double size, {FontWeight weight = FontWeight.w700, Color color = MwColors.white, double height = 1.35}) =>
      GoogleFonts.rubik(fontSize: size, fontWeight: weight, color: color, height: height);

  static final TextStyle title = display(30);
  static final TextStyle button = display(30, color: MwColors.ink);
  static final TextStyle label = body(14, weight: FontWeight.w800);
  static final TextStyle caption = body(13, weight: FontWeight.w700, color: MwColors.mossText);
  static final TextStyle chip = body(13, weight: FontWeight.w800, color: MwColors.ink);
}
