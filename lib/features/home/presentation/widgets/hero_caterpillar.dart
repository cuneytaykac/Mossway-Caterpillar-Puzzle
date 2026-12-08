import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/butterfly_drawing.dart';

/// Ana ekran görseli (tasarım: Bot-Ana): büyük bir yaprağın üstünde
/// gülümseyen tırtıl, önünde böğürtlen, yukarıda kelebek.
/// Çizim tasarımdaki 350×290 birimlik alandan ekran boyutuna ölçeklenir.
class HeroCaterpillar extends StatelessWidget {
  const HeroCaterpillar({super.key, this.width = 300});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: context.strings.heroImage,
      child: SizedBox(
        width: width,
        height: width * 290 / 350,
        child: const CustomPaint(painter: _HeroPainter()),
      ),
    );
  }
}

class _HeroPainter extends CustomPainter {
  const _HeroPainter();

  /// Tırtılın gövde çizgisi ve iki yan gölge çizgisi (tasarımdan alındı).
  static const _body = [
    Offset(40, 222), Offset(47.6, 225.1), Offset(55.3, 227.5), Offset(63, 229.2),
    Offset(70.8, 230.1), Offset(78.6, 230.4), Offset(86.2, 230), Offset(93.8, 228.9),
    Offset(101.2, 227.2), Offset(108.3, 224.8), Offset(115.2, 221.8), Offset(121.8, 218.2),
    Offset(128, 214), Offset(134, 209.6), Offset(140, 205.5), Offset(146.1, 201.8),
    Offset(152.2, 198.3), Offset(158.4, 195.2), Offset(164.8, 192.5), Offset(171.2, 190.2),
    Offset(177.8, 188.4), Offset(184.5, 187), Offset(191.5, 186.1), Offset(198.6, 185.8),
    Offset(206, 186),
  ];
  static const _sideLow = [
    Offset(35.3, 233.5), Offset(43.4, 236.8), Offset(52.1, 239.5), Offset(61, 241.4),
    Offset(69.8, 242.5), Offset(78.7, 242.8), Offset(87.5, 242.4), Offset(96.1, 241.1),
    Offset(104.6, 239.1), Offset(112.8, 236.4), Offset(120.7, 233), Offset(128.3, 228.8),
    Offset(135.1, 224.1), Offset(141.1, 219.8), Offset(146.8, 215.9), Offset(152.4, 212.4),
    Offset(158, 209.3), Offset(163.6, 206.5), Offset(169.3, 204.1), Offset(174.9, 202),
    Offset(180.7, 200.4), Offset(186.5, 199.2), Offset(192.5, 198.5), Offset(198.7, 198.2),
    Offset(205.6, 198.4),
  ];
  static const _sideHigh = [
    Offset(44.7, 210.5), Offset(51.8, 213.5), Offset(58.4, 215.5), Offset(65.1, 216.9),
    Offset(71.8, 217.8), Offset(78.4, 218), Offset(85, 217.6), Offset(91.5, 216.7),
    Offset(97.8, 215.2), Offset(103.9, 213.2), Offset(109.8, 210.7), Offset(115.3, 207.6),
    Offset(120.9, 203.9), Offset(126.9, 199.5), Offset(133.3, 195.1), Offset(139.8, 191.1),
    Offset(146.4, 187.3), Offset(153.2, 183.9), Offset(160.2, 180.9), Offset(167.4, 178.4),
    Offset(174.9, 176.3), Offset(182.5, 174.8), Offset(190.4, 173.8), Offset(198.5, 173.4),
    Offset(206.4, 173.6),
  ];

  static const _leafEdge = Color(0xFF7E9461);
  static const _leafFace = Color(0xFFA9BC88);
  static const _faceInk = Color(0xFF3A4128);
  static const _seam = Color(0xFF6E8746);

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 350, size.height / 290);
    _paintLeaf(canvas);
    _paintBody(canvas);
    _paintHead(canvas);
    _paintBerry(canvas);
    const ButterflyDrawing(ButterflyPalette.rose)
        .paint(canvas, at: const Offset(270, 62), scale: 0.7, rotationDegrees: 14);
    canvas.restore();
  }

  void _paintLeaf(Canvas canvas) {
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(180, 262), width: 300, height: 28),
      Paint()..color = Colors.black.withValues(alpha: 0.12),
    );
    canvas.drawPath(
      Path()
        ..moveTo(10, 236)
        ..cubicTo(40, 150, 170, 120, 330, 168)
        ..cubicTo(300, 240, 160, 280, 10, 236)
        ..close(),
      Paint()..color = _leafEdge,
    );
    canvas.drawPath(
      Path()
        ..moveTo(14, 232)
        ..cubicTo(50, 160, 170, 132, 322, 170)
        ..cubicTo(292, 228, 160, 266, 14, 232)
        ..close(),
      Paint()..color = _leafFace,
    );
    final vein = Paint()
      ..color = _leafEdge
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(24, 232)
        ..cubicTo(120, 210, 220, 190, 316, 172),
      vein..strokeWidth = 4,
    );
    canvas.drawPath(
      Path()
        ..moveTo(120, 214)
        ..lineTo(104, 182)
        ..moveTo(190, 196)
        ..lineTo(182, 166)
        ..moveTo(250, 186)
        ..lineTo(250, 160),
      vein..strokeWidth = 3,
    );
  }

  Path _line(List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    return path;
  }

  void _stroke(Canvas canvas, Path path, double width, Color color, {bool roundCap = true}) {
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = roundCap ? StrokeCap.round : StrokeCap.butt,
    );
  }

  void _paintBody(Canvas canvas) {
    final body = _line(_body);
    _stroke(canvas, body.shift(const Offset(1.5, 4)), 38, Colors.black.withValues(alpha: 0.16));
    _stroke(canvas, body, 40, AppColors.caterpillarLine);
    _stroke(canvas, body, 37.4, AppColors.caterpillarBody);
    final side = AppColors.caterpillarSide.withValues(alpha: 0.75);
    _stroke(canvas, _line(_sideLow), 8.4, side);
    _stroke(canvas, _line(_sideHigh), 8.4, side);
    _stroke(canvas, body, 11, AppColors.caterpillarLight.withValues(alpha: 0.8));
    _stroke(canvas, body, 1.4, _seam.withValues(alpha: 0.7), roundCap: false);
  }

  void _paintHead(Canvas canvas) {
    canvas
      ..save()
      ..translate(228, 176)
      ..scale(1.6);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(2, 4), width: 34, height: 30),
      Paint()..color = Colors.black.withValues(alpha: 0.14),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-6, -15)
        ..cubicTo(-8, -21, -11, -24, -13, -26)
        ..moveTo(6, -15)
        ..cubicTo(8, -21, 11, -24, 13, -26),
      Paint()
        ..color = _seam
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
    const head = Rect.fromLTWH(-17, -17, 34, 34);
    canvas.drawCircle(
      Offset.zero,
      17,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.24, -0.4),
          radius: 0.8,
          colors: [AppColors.caterpillarHeadLight, AppColors.caterpillarHeadDark],
        ).createShader(head),
    );
    canvas.drawCircle(
      Offset.zero,
      17,
      Paint()
        ..color = AppColors.caterpillarLine
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(-5, -8), width: 14, height: 7),
      Paint()..color = Colors.white.withValues(alpha: 0.3),
    );
    final eye = Paint()..color = _faceInk;
    final glint = Paint()..color = Colors.white;
    canvas
      ..drawOval(Rect.fromCenter(center: const Offset(-3.5, 0), width: 4.8, height: 5.6), eye)
      ..drawOval(Rect.fromCenter(center: const Offset(7.5, 0), width: 4.8, height: 5.6), eye)
      ..drawCircle(const Offset(-2.8, -0.9), 0.8, glint)
      ..drawCircle(const Offset(8.2, -0.9), 0.8, glint);
    canvas.drawPath(
      Path()
        ..moveTo(-1.4, 7)
        ..quadraticBezierTo(1.2, 9, 3.8, 7),
      Paint()
        ..color = _faceInk
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  void _paintBerry(Canvas canvas) {
    canvas
      ..save()
      ..translate(292, 210);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 15.3), width: 28.8, height: 8.4),
      Paint()..color = Colors.black.withValues(alpha: 0.2),
    );
    canvas.drawCircle(
      Offset.zero,
      17,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.24, -0.36),
          radius: 0.75,
          colors: [AppColors.berry300, Color(0xFF4A1F3A)],
        ).createShader(const Rect.fromLTWH(-17, -17, 34, 34)),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(-5.9, -6.8), width: 7.4, height: 4.4),
      Paint()..color = Colors.white.withValues(alpha: 0.45),
    );
    canvas.drawPath(
      Path()
        ..moveTo(1, -17)
        ..quadraticBezierTo(4, -23, 10, -24)
        ..quadraticBezierTo(8, -18, 1, -17)
        ..close(),
      Paint()..color = AppColors.leaf700,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HeroPainter oldDelegate) => false;
}
