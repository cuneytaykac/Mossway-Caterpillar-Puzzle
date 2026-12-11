import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';

/// Ana ekranın altındaki ince şerit: bulunduğun bölgenin adı ve bölgedeki
/// ilerleme. Oyuncu bir sonraki kapıya ne kadar kaldığını buradan görür.
class RegionStrip extends StatelessWidget {
  const RegionStrip({
    super.key,
    required this.index,
    required this.done,
    required this.size,
  });

  /// Bölge numarası (1'den başlar).
  final int index;

  /// Bölgede bitirilen bölüm sayısı.
  final int done;

  /// Bölgedeki bölüm sayısı.
  final int size;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final label = '${strings.regionTag(index)} · ${strings.regionName(index)}';
    return Semantics(
      label: '$label — $done/$size',
      excludeSemantics: true,
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: MwColors.forestDeep,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MwText.body(12, weight: FontWeight.w800, color: MwColors.lime, height: 1),
              ),
            ),
            const SizedBox(width: 10),
            for (var i = 0; i < size; i++)
              Padding(
                padding: EdgeInsets.only(left: i == 0 ? 0 : 4),
                child: _Dot(state: i < done
                    ? _DotState.done
                    : i == done
                        ? _DotState.current
                        : _DotState.todo),
              ),
          ],
        ),
      ),
    );
  }
}

enum _DotState { done, current, todo }

class _Dot extends StatelessWidget {
  const _Dot({required this.state});

  final _DotState state;

  @override
  Widget build(BuildContext context) {
    final current = state == _DotState.current;
    final diameter = current ? 12.0 : 9.0;
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: switch (state) {
          _DotState.done => MwColors.lime,
          _DotState.current => MwColors.sun,
          _DotState.todo => MwColors.panelLine,
        },
        border: current ? Border.all(color: MwColors.ink, width: 2) : null,
      ),
    );
  }
}
