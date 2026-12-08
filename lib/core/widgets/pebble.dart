import 'package:material_ui/material_ui.dart';

/// Çakıl biçimi: köşeleri gerçek boyuttan yüzde olarak hesaplanan düzensiz
/// elips (tasarım: Taş buton A ve B). Genişliği içeriğe göre değişen
/// parçalarda da doğru çalışır.
class PebbleShape extends ShapeBorder {
  const PebbleShape({this.variantB = false});

  final bool variantB;

  BorderRadius radiusFor(Size s) {
    Radius r(double x, double y) => Radius.elliptical(s.width * x, s.height * y);
    return variantB
        ? BorderRadius.only(topLeft: r(.55, .45), topRight: r(.45, .58), bottomRight: r(.52, .42), bottomLeft: r(.48, .55))
        : BorderRadius.only(topLeft: r(.46, .56), topRight: r(.54, .44), bottomRight: r(.42, .56), bottomLeft: r(.58, .44));
  }

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRRect(radiusFor(rect.size).toRRect(rect));

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => getOuterPath(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;
}

/// Çakıl biçimli yüzey: altta koyu iç kenar, üstte ışık, altında sert gölge
/// (tasarım: ayarlar taşı, yaprak sayacı, Reklam yok).
class Pebble extends StatelessWidget {
  const Pebble({
    super.key,
    required this.face,
    required this.edge,
    required this.child,
    this.width,
    this.height,
    this.variantB = false,
    this.edgeDepth = 5,
    this.onTap,
    this.semanticLabel,
    this.padding = EdgeInsets.zero,
  });

  final Color face;
  final Color edge;
  final Widget child;
  final double? width;
  final double? height;
  final bool variantB;
  final double edgeDepth;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final shape = PebbleShape(variantB: variantB);
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: Container(
        width: width,
        height: height,
        decoration: ShapeDecoration(
          color: edge,
          shape: shape,
          shadows: const [BoxShadow(color: Color(0x59281A0A), offset: Offset(0, 4))],
        ),
        padding: EdgeInsets.only(bottom: edgeDepth),
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            decoration: ShapeDecoration(
              shape: shape,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.lerp(face, Colors.white, 0.55)!, face, face],
                stops: const [0, 0.07, 1],
              ),
            ),
            child: InkWell(
              customBorder: shape,
              onTap: onTap,
              child: Padding(padding: padding, child: Center(widthFactor: 1, child: child)),
            ),
          ),
        ),
      ),
    );
  }
}
