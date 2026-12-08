import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_sheet.dart';

/// Dil seçimi için alt sayfa. Seçilen kodu (ya da telefonun dili için `''`)
/// döndürür; kapatılırsa `null`.
Future<String?> showLanguageSheet(BuildContext context, {required String? current}) {
  return MwSheet.show<String>(
    context,
    builder: (sheetContext) {
      final strings = sheetContext.strings;
      final phoneName = strings.languageName;
      return MwSheet(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 10, 6, 4),
                child: Text(strings.language, style: MwText.display(28, color: MwColors.ink)),
              ),
              _Option(
                label: strings.phoneLanguage,
                subtitle: strings.currentLanguage(phoneName),
                selected: current == null,
                onTap: () => Navigator.of(sheetContext).pop(''),
                divider: true,
              ),
              for (final code in AppStrings.languageCodes)
                _Option(
                  label: AppStrings.forLanguage(code).languageName,
                  selected: current == code,
                  onTap: () => Navigator.of(sheetContext).pop(code),
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _Option extends StatelessWidget {
  const _Option({required this.label, required this.selected, required this.onTap, this.subtitle, this.divider = false});

  final String label;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? const Color(0xFFFFE7A3) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 52),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: divider
                  ? const BoxDecoration(border: Border(bottom: BorderSide(color: MwColors.creamLine, width: 2)))
                  : null,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(label,
                            style: MwText.body(16, weight: selected ? FontWeight.w800 : FontWeight.w700, color: MwColors.ink)),
                        if (subtitle != null)
                          Text(subtitle!, style: MwText.body(13, weight: FontWeight.w600, color: MwColors.creamMuted)),
                      ],
                    ),
                  ),
                  if (selected)
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: MwColors.leafGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: MwColors.ink, width: 2.5),
                      ),
                      child: const Icon(Icons.check_rounded, size: 18, color: MwColors.ink),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
}
