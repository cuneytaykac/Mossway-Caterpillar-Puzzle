import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_panel.dart';
import '../../../level/level_providers.dart';
import '../../../progress/presentation/progress_view_model.dart';
import '../../../tutorial/presentation/seen_rules_view_model.dart';

/// İlerlemeyi sıfırlama / hepsini açma ve kural kartlarını yeniden gösterme.
/// Test alanında bölüm bitirmek gerçek ilerlemeyi de değiştirir; buradan geri alınır.
class DevProgressPanel extends ConsumerWidget {
  const DevProgressPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final highest = ref.watch(progressViewModelProvider).value?.highestCompleted ?? 0;
    final total = ref.watch(levelPackProvider).value?.length ?? 0;
    final progress = ref.read(progressViewModelProvider.notifier);

    void done(String message) => ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

    return MwPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('İlerleme: $highest / $total bölüm bitti',
              style: MwText.body(15, weight: FontWeight.w800, color: MwColors.softText)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _DevButton(
                label: 'Sıfırla',
                color: MwColors.berry,
                onTap: () async {
                  await progress.setHighestCompleted(0);
                  done('İlerleme sıfırlandı');
                },
              ),
              _DevButton(
                label: 'Hepsini aç',
                color: MwColors.lime,
                onTap: () async {
                  await progress.setHighestCompleted(total);
                  done('Bütün bölümler ve kelebekler açıldı');
                },
              ),
              _DevButton(
                label: 'Kural kartlarını yeniden göster',
                color: MwColors.sun,
                onTap: () async {
                  await ref.read(seenRulesViewModelProvider.notifier).forgetAll();
                  done('Kural kartları bölümlerde yeniden çıkacak');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DevButton extends StatelessWidget {
  const _DevButton({required this.label, required this.color, required this.onTap});

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: MwColors.ink, width: 2.5),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Text(label, style: MwText.body(14, weight: FontWeight.w800, color: MwColors.ink)),
          ),
        ),
      );
}
