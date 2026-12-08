import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';

/// Dil seçimi için alt sayfa. Seçilen kodu (ya da telefonun dili için `''`)
/// döndürür; kapatılırsa `null`.
Future<String?> showLanguageSheet(BuildContext context, {required String? current}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.paper,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(26), topRight: Radius.circular(22)),
    ),
    builder: (sheetContext) {
      final strings = sheetContext.strings;
      Widget option(String label, String value, bool selected) => ListTile(
            title: Text(
              label,
              style: GoogleFonts.nunito(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.ink),
            ),
            trailing: selected ? const Icon(Icons.check_rounded, color: AppColors.sage700) : null,
            onTap: () => Navigator.of(sheetContext).pop(value),
          );
      return SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            option(strings.phoneLanguage, '', current == null),
            for (final code in AppStrings.languageCodes)
              option(AppStrings.forLanguage(code).languageName, code, current == code),
          ],
        ),
      );
    },
  );
}
