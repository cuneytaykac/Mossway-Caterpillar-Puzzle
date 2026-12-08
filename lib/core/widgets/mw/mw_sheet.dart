import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Krem alt sayfa: üstte tutamak, yuvarlak üst köşeler.
class MwSheet extends StatelessWidget {
  const MwSheet({super.key, required this.child, this.padding = const EdgeInsets.fromLTRB(18, 14, 18, 26)});

  final Widget child;
  final EdgeInsets padding;

  static Future<T?> show<T>(BuildContext context, {required WidgetBuilder builder}) => showModalBottomSheet<T>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: MwColors.forestNight.withValues(alpha: 0.72),
        builder: builder,
      );

  @override
  Widget build(BuildContext context) => Container(
        // Yalnız üst kenarda kontur: yuvarlak köşeli kutuda tek kenar
        // çizilemediği için mürekkep rengi dış kutu 3 px yukarıdan taşar.
        padding: const EdgeInsets.only(top: 3),
        decoration: const BoxDecoration(
          color: MwColors.ink,
          borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
        ),
        child: Container(
        decoration: const BoxDecoration(
          color: MwColors.cream,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: padding,
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(color: const Color(0xFFD9C79A), borderRadius: BorderRadius.circular(3)),
                ),
              ),
              Flexible(child: DefaultTextStyle.merge(style: const TextStyle(color: MwColors.ink), child: child)),
            ],
          ),
        ),
        ),
      );
}
