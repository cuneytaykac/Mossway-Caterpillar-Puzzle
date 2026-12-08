import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Oyun alanının üstündeki kısa not (tasarım: Hata ve İpucu ekranları).
/// Hata notu pembe, bilgi notu krem; -1° eğik durur.
class ToastNote extends StatelessWidget {
  const ToastNote({super.key, required this.text, this.isError = false});

  final String text;
  final bool isError;

  static const _radius = BorderRadius.only(
    topLeft: Radius.circular(18),
    topRight: Radius.circular(14),
    bottomRight: Radius.circular(20),
    bottomLeft: Radius.circular(12),
  );

  @override
  Widget build(BuildContext context) {
    final background = isError ? const Color(0xFFF2E1DC) : const Color(0xFFFFF4DC);
    final edge = isError ? const Color(0xFFD9B9B0) : const Color(0xFFD9C39A);
    final ink = isError ? const Color(0xFF6E2E4E) : const Color(0xFF2B1E12);
    return Semantics(
      liveRegion: true,
      child: Transform.rotate(
        angle: -1 * math.pi / 180,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: _radius,
            boxShadow: [
              BoxShadow(color: edge, offset: const Offset(0, 4)),
              const BoxShadow(color: Color(0x40000000), offset: Offset(0, 8), blurRadius: 14),
            ],
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.fraunces(fontSize: 17, fontWeight: FontWeight.w800, color: ink),
          ),
        ),
      ),
    );
  }
}
