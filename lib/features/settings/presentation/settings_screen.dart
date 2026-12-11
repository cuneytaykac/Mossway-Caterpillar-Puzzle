import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_info.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mw_icon_button.dart';
import '../../../core/widgets/mw/mw_toggle.dart';
import 'settings_view_model.dart';
import 'state/settings_state.dart';
import 'widgets/language_sheet.dart';

/// Ayarlar ekranı: ses, titreşim, dil; reklamlar ve satın alımlar; gizlilik.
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
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    MwBackButton(tooltip: strings.backToHome, onPressed: () => context.go(AppRoutes.home)),
                    const SizedBox(width: 12),
                    Text(strings.settings, style: MwText.display(30)),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Group(rows: [
                          _Row(
                            icon: Icons.volume_up_rounded,
                            tint: MwColors.lime,
                            label: strings.sound,
                            onTap: () => viewModel.setSound(!settings.soundOn),
                            trailing: MwToggle(label: strings.sound, value: settings.soundOn, onChanged: viewModel.setSound),
                          ),
                          _Row(
                            icon: Icons.vibration_rounded,
                            tint: MwColors.lime,
                            label: strings.vibration,
                            onTap: () => viewModel.setHaptics(!settings.hapticsOn),
                            trailing:
                                MwToggle(label: strings.vibration, value: settings.hapticsOn, onChanged: viewModel.setHaptics),
                          ),
                          _Row(
                            icon: Icons.language_rounded,
                            tint: MwColors.lime,
                            label: strings.language,
                            trailing: _Value(text: languageLabel),
                            onTap: () async {
                              final picked = await showLanguageSheet(context, current: settings.languageCode);
                              if (picked != null) viewModel.setLanguage(picked.isEmpty ? null : picked);
                            },
                          ),
                        ]),
                        const SizedBox(height: 16),
                        _Group(rows: [
                          _Row(
                            icon: Icons.block_rounded,
                            tint: MwColors.sun,
                            label: strings.removeAds,
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: MwColors.sun,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: MwColors.ink, width: 2.5),
                              ),
                              child: Text(strings.pricePlaceholder, style: MwText.chip),
                            ),
                            onTap: () => context.go(AppRoutes.removeAds),
                          ),
                          _Row(
                            icon: Icons.restore_rounded,
                            tint: MwColors.sun,
                            label: strings.restorePurchases,
                            trailing: const _Value(),
                            onTap: () => later(strings.purchasesInStoreVersion),
                          ),
                        ]),
                        const SizedBox(height: 16),
                        _Group(rows: [
                          _Row(
                            icon: Icons.shield_outlined,
                            tint: const Color(0xFFCDE8FF),
                            label: strings.privacySettings,
                            trailing: const _Value(),
                            onTap: () => later(strings.consentInStoreVersion),
                          ),
                          _Row(
                            icon: Icons.description_outlined,
                            tint: const Color(0xFFCDE8FF),
                            label: strings.privacyPolicy,
                            trailing: const Icon(Icons.open_in_new_rounded, size: 18, color: MwColors.mossText),
                            onTap: () async {
                              final opened = await launchUrl(
                                Uri.parse(AppInfo.privacyPolicyUrl),
                                mode: LaunchMode.externalApplication,
                              );
                              if (!opened) later(strings.privacyPolicySoon);
                            },
                          ),
                        ]),
                        // Test alanı yalnızca geliştirirken görünür; mağaza sürümünde yoktur.
                        if (kDebugMode) ...[
                          const SizedBox(height: 16),
                          _Group(rows: [
                            _Row(
                              icon: Icons.science_outlined,
                              tint: MwColors.berry,
                              label: 'Test alanı',
                              trailing: const _Value(text: 'DEV'),
                              onTap: () => context.go(AppRoutes.dev),
                            ),
                          ]),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Transform.rotate(
                    angle: -3 * math.pi / 180,
                    child: Text(AppInfo.name, style: MwText.display(24, color: MwColors.lime)),
                  ),
                ),
                const SizedBox(height: 6),
                Text(strings.version(AppInfo.version),
                    textAlign: TextAlign.center, style: MwText.body(13, weight: FontWeight.w600, color: MwColors.mossText)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: ColoredBox(
          color: MwColors.forestDeep,
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) const Divider(height: 2, thickness: 2, color: MwColors.panelLine),
                rows[i],
              ],
            ],
          ),
        ),
      );
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.tint, required this.label, required this.trailing, required this.onTap});

  final IconData icon;
  final Color tint;
  final String label;
  final Widget trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 58),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: MwColors.ink, width: 2.5),
                  ),
                  child: Icon(icon, size: 20, color: MwColors.ink),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(label, style: MwText.body(16, weight: FontWeight.w700))),
                trailing,
              ],
            ),
          ),
        ),
      );
}

class _Value extends StatelessWidget {
  const _Value({this.text});

  final String? text;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (text != null) Text(text!, style: MwText.body(15, weight: FontWeight.w700, color: MwColors.lime)),
          const Icon(Icons.chevron_right_rounded, color: MwColors.mossText),
        ],
      );
}
