import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';

/// Test alanında bölüm başlığı (sliver).
class DevSectionTitle extends StatelessWidget {
  const DevSectionTitle(this.title, this.caption, {super.key});

  final String title;
  final String caption;

  @override
  Widget build(BuildContext context) => SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 26, 16, 10),
        sliver: SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: MwText.display(24, color: MwColors.lime)),
              Text(caption, style: MwText.body(13, weight: FontWeight.w600, color: MwColors.mossText)),
            ],
          ),
        ),
      );
}
