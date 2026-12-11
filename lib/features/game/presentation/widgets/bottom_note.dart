import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_text.dart';

/// En alttaki küçük not: "Yenen yaprak 22/36 · Kelebeğe 1 bölüm".
class BottomNote extends StatelessWidget {
  const BottomNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: MwText.caption);
}
