import 'package:flutter/painting.dart';

/// Mossway "canlı" tasarımının renkleri (tasarım tuvali: Mossway – Canlı Tasarım).
abstract final class MwColors {
  // Orman zemini
  static const forest = Color(0xFF0E3B2C);
  static const forestDeep = Color(0xFF0A2E22);
  static const forestNight = Color(0xFF081F17);
  static const panel = Color(0xFF123F31);
  static const panelLine = Color(0xFF14493A);
  static const decorLeaf = Color(0xFF145240);
  static const decorLeafLight = Color(0xFF1B6B4F);
  static const moss = Color(0xFF2E8A5E);
  static const mossText = Color(0xFF8FC2A6);
  static const softText = Color(0xFFCFE8D8);

  // Vurgu renkleri
  static const lime = Color(0xFFB6F03C);
  static const limeDeep = Color(0xFF8BE22E);
  static const leafGreen = Color(0xFF7ED321);
  static const sun = Color(0xFFFFC21A);
  /// Kütük tüneli: kabuk ve kesit.
  static const bark = Color(0xFF7A4A22);
  static const logWood = Color(0xFFD9A066);
  static const logRing = Color(0xFFB07A40);

  /// Tünel çiftlerinin renkleri: aynı renkli iki uç birbirine bağlıdır.
  static const tunnelPairs = [sun, dew, berry, lime];

  /// Kaygan yaprağın su damlası.
  static const dew = Color(0xFF4FC3F7);
  static const sunLight = Color(0xFFFFF4C9);
  static const berry = Color(0xFFFF4F8B);
  static const berryDeep = Color(0xFFD81B65);
  static const blush = Color(0xFFFF8FB0);
  static const purple = Color(0xFF5B2A86);
  static const purpleRay = Color(0xFF6B35A0);
  static const purpleText = Color(0xFFF3D9FF);

  // Bölge bariyerleri: her kilitli bölge, öğreteceği kuralın malzemesinden.
  /// Diken çalısı: odun gövde ve sivri dikenler.
  static const barrierWood = Color(0xFF4A2E14);
  static const barrierWoodLight = Color(0xFF6B4320);
  static const barrierThorn = Color(0xFFF4E8CE);
  static const barrierLeaf = Color(0xFF1E4A22);
  static const barrierLeafLine = Color(0xFF0E2C13);
  /// Yabani böğürtlen salkımı.
  static const wildBerry = Color(0xFF3A1856);
  static const wildBerryLight = Color(0xFF4C2070);
  static const wildBerryDeep = Color(0xFF2B1140);
  static const wildBerryLine = Color(0xFF190920);
  /// Tahta çit bariyeri: çapraz çakılmış kalas.
  static const fenceBoard = Color(0xFFC98A4A);
  /// Devrilmiş kütük: kabuk çizgisi ve üstündeki yosun.
  static const logBarkLine = Color(0xFF5E3517);
  static const mossBright = Color(0xFF4FA61C);
  static const mossBrightLine = Color(0xFF2A5A10);
  /// Çiy perdesi: iki kat yaprak, damar ve ıslak parlama.
  static const dewLeafBack = Color(0xFF20531F);
  static const dewLeafBackLine = Color(0xFF0E2A0A);
  static const dewLeaf = Color(0xFF2F6B33);
  static const dewLeafLine = Color(0xFF15340F);
  static const dewVein = Color(0xFF4E9644);
  static const dewGloss = Color(0xFFDFF7C8);
  static const dewVine = Color(0xFF3A5E2A);
  static const dewVineLight = Color(0xFF5F9044);
  /// Sarmaşık düğümü: gövde, parlama, filiz ve yaprak.
  static const vineCord = Color(0xFF3E7A3A);
  static const vineHighlight = Color(0xFF63A851);
  static const vineTendril = Color(0xFF5EA64C);
  static const ivyLeaf = Color(0xFF357A38);
  static const ivyLeafDark = Color(0xFF255A28);
  /// Kilitli bölgenin karartması ve düğümleri.
  static const regionVeil = Color(0xFF061E16);
  static const lockedNode = Color(0xFF0B2B20);
  static const lockedNodeLine = Color(0xFF1A4A38);
  static const lockedNodeText = Color(0xFF225845);

  // Kontur ve kâğıt
  static const ink = Color(0xFF2A1606);
  static const cream = Color(0xFFFFF6E0);
  static const creamLine = Color(0xFFE3D3AA);
  static const creamMuted = Color(0xFF7A6638);
  static const white = Color(0xFFFFFFFF);

  // Oyun tahtası
  static const boardWood = Color(0xFF5C3A1E);
  static const boardRim = Color(0xFF7A5230);
  static const tile = Color(0xFF24502F);
  static const tileTop = Color(0xFF2F6A3D);
  static const tileBottom = Color(0xFF183A22);
  static const tileEaten = Color(0xFF6E4A28);
  static const tileEatenTop = Color(0xFF5A3B1E);
  static const fence = Color(0xFFD89A55);
  static const fencePost = Color(0xFFA9682E);

  // Geri bildirim
  static const error = Color(0xFFE5483A);
  static const errorRing = Color(0xFFFF5A4F);
  static const errorBg = Color(0xFFFFE1DC);
  static const errorText = Color(0xFF8A1C10);
  static const hintText = Color(0xFF5A3E00);
}
