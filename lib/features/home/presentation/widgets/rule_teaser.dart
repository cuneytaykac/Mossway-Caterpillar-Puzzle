import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';

/// En alttaki not: sıradaki yeni kural.
class RuleTeaser extends StatelessWidget {
  const RuleTeaser({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: Color(0xF2FFF4DC),
        borderRadius: BorderRadius.all(Radius.elliptical(160, 20)),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.caption.copyWith(color: const Color(0xFF5C4A36)),
      ),
    );
  }
}
