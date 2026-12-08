import 'package:flutter/painting.dart';

/// Bilerek eşitsiz köşeler (tasarım sistemi: Biçimler).
abstract final class AppShapes {
  static const paperCard = BorderRadius.only(
    topLeft: Radius.elliptical(22, 18),
    topRight: Radius.elliptical(18, 24),
    bottomRight: Radius.elliptical(24, 16),
    bottomLeft: Radius.elliptical(16, 22),
  );

  static const leafButton = BorderRadius.only(
    topLeft: Radius.circular(40),
    topRight: Radius.circular(16),
    bottomRight: Radius.circular(40),
    bottomLeft: Radius.circular(16),
  );

  static const honeyButton = BorderRadius.only(
    topLeft: Radius.circular(16),
    topRight: Radius.circular(40),
    bottomRight: Radius.circular(16),
    bottomLeft: Radius.circular(40),
  );

  static const plank = BorderRadius.only(
    topLeft: Radius.circular(10),
    topRight: Radius.circular(14),
    bottomRight: Radius.circular(9),
    bottomLeft: Radius.circular(13),
  );

  static const boardFrame = BorderRadius.all(Radius.circular(16));

  /// Çakıl taşı biçimi; yüzdeler [size] üzerinden hesaplanır.
  /// İki varyant var; yan yana iki taş aynı varyantı kullanmaz.
  static BorderRadius stone(Size size, {bool variantB = false}) {
    Radius r(double x, double y) => Radius.elliptical(size.width * x, size.height * y);
    return variantB
        ? BorderRadius.only(
            topLeft: r(.55, .45),
            topRight: r(.45, .58),
            bottomRight: r(.52, .42),
            bottomLeft: r(.48, .55),
          )
        : BorderRadius.only(
            topLeft: r(.46, .56),
            topRight: r(.54, .44),
            bottomRight: r(.42, .56),
            bottomLeft: r(.58, .44),
          );
  }
}
