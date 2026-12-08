import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_info.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/leaf_toggle.dart';
import '../../../core/widgets/meadow_background.dart';
import '../../../core/widgets/pebble.dart';
import '../../../core/widgets/wood_plank.dart';
import 'settings_view_model.dart';
import 'state/settings_state.dart';
import 'widgets/language_sheet.dart';
import 'widgets/settings_card.dart';

/// Ayarlar ekranı (tasarım: Bot-Ayarlar).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider).value ?? const SettingsState();
    final viewModel = ref.read(settingsViewModelProvider.notifier);
    final strings = context.strings;
    final languageLabel = settings.languageCode == null
        ? strings.phoneLanguage
        : AppStrings.forLanguage(settings.languageCode!).languageName;

    void later(String message) => ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

    return Scaffold(
      body: MeadowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 22),
                  child: Row(
                    children: [
                      Pebble(
                        face: AppColors.stone300,
                        edge: AppColors.stone500,
                        width: 48,
                        height: 48,
                        semanticLabel: strings.backToHome,
                        onTap: () => context.go(AppRoutes.home),
                        child: const Icon(Icons.chevron_left_rounded, size: 28, color: Color(0xFF2B1E12)),
                      ),
                      Expanded(child: Center(child: WoodPlank(title: strings.settings))),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SettingsCard(rows: [
                  SettingsRow(
                    title: strings.sound,
                    onTap: () => viewModel.setSound(!settings.soundOn),
                    trailing: LeafToggle(label: strings.sound, value: settings.soundOn, onChanged: viewModel.setSound),
                  ),
                  SettingsRow(
                    title: strings.vibration,
                    onTap: () => viewModel.setHaptics(!settings.hapticsOn),
                    trailing: LeafToggle(
                      label: strings.vibration,
                      value: settings.hapticsOn,
                      onChanged: viewModel.setHaptics,
                    ),
                  ),
                  SettingsRow(
                    title: strings.language,
                    trailing: SettingsValue(text: languageLabel),
                    onTap: () async {
                      final picked = await showLanguageSheet(context, current: settings.languageCode);
                      if (picked != null) viewModel.setLanguage(picked.isEmpty ? null : picked);
                    },
                  ),
                ]),
                const SizedBox(height: 18),
                SettingsCard(rows: [
                  SettingsRow(
                    title: strings.removeAds,
                    trailing: PriceBadge(text: strings.pricePlaceholder),
                    onTap: () => later(strings.purchasesInStoreVersion),
                  ),
                  SettingsRow(
                    title: strings.restorePurchases,
                    onTap: () => later(strings.purchasesInStoreVersion),
                  ),
                ]),
                const SizedBox(height: 18),
                SettingsCard(rows: [
                  SettingsRow(
                    title: strings.privacySettings,
                    trailing: const SettingsValue(),
                    onTap: () => later(strings.consentInStoreVersion),
                  ),
                  SettingsRow(
                    title: strings.privacyPolicy,
                    trailing: const SettingsValue(),
                    onTap: () async {
                      final opened = await launchUrl(
                        Uri.parse(AppInfo.privacyPolicyUrl),
                        mode: LaunchMode.externalApplication,
                      );
                      if (!opened) later(strings.privacyPolicySoon);
                    },
                  ),
                ]),
                const Spacer(),
                Text(
                  '${AppInfo.name} · ${strings.version(AppInfo.version)}',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF55603F),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

