import 'package:flutter/painting.dart';

/// Bahçe kelebeklerinin renkleri (üst kanat, alt kanat). İlk yedisi
/// tasarımdan (Bot-Bahce); kalan beşi aynı tarzda eklendi. Adları çeviride.
const List<({Color upper, Color lower})> butterflyPalettes = [
  (upper: Color(0xFF9DB4C8), lower: Color(0xFFD7A24A)), // Gök
  (upper: Color(0xFFC9A3B0), lower: Color(0xFFC98A4A)), // Gül
  (upper: Color(0xFFD9C77A), lower: Color(0xFF9DB4C8)), // Limon
  (upper: Color(0xFFA99BB8), lower: Color(0xFFC9A3B0)), // Lavanta
  (upper: Color(0xFFC98B6E), lower: Color(0xFFD9C77A)), // Mercan
  (upper: Color(0xFF9CBFA8), lower: Color(0xFF7E95B0)), // Nane
  (upper: Color(0xFF5B6B8C), lower: Color(0xFFD7A24A)), // Gece
  (upper: Color(0xFFA9BC88), lower: Color(0xFFD7A24A)), // Yaprak
  (upper: Color(0xFFD8C39A), lower: Color(0xFF9C7B5B)), // Kum
  (upper: Color(0xFF8E6A8C), lower: Color(0xFFD9C77A)), // Erik
  (upper: Color(0xFFB97A55), lower: Color(0xFF9DB4C8)), // Pas
  (upper: Color(0xFFE6E1D4), lower: Color(0xFF9DB4C8)), // Kar
];
