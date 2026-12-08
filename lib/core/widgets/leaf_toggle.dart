import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Açma-kapama anahtarı (tasarım: Toggle). Durum tutmaz; değeri dışarıdan alır,
/// geçiş örtük animasyonla yapılır.
class LeafToggle extends StatelessWidget {
  const LeafToggle({super.key, required this.value, required this.onChanged, required this.label});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;

  static const _radius = BorderRadius.only(
    topLeft: Radius.circular(18),
    topRight: Radius.circular(15),
    bottomRight: Radius.circular(18),
    bottomLeft: Radius.circular(15),
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      label: label,
      child: GestureDetector(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 56,
          height: 34,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: _radius,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.lerp(value ? AppColors.sage500 : const Color(0xFFCDBB98), Colors.black, 0.12)!,
                value ? AppColors.sage500 : const Color(0xFFCDBB98),
              ],
              stops: const [0, 0.1],
            ),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 150),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 26,
              height: 26,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF4DC),
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Color(0x40000000), offset: Offset(0, 2))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
