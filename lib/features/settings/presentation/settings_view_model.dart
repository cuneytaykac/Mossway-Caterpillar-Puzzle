import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/app_settings.dart';
import '../settings_providers.dart';
import 'state/settings_state.dart';

final settingsViewModelProvider =
    AsyncNotifierProvider<SettingsViewModel, SettingsState>(SettingsViewModel.new);

/// Ayarlar; uygulama boyunca yaşar, her değişiklik hemen kaydedilir.
class SettingsViewModel extends AsyncNotifier<SettingsState> {
  @override
  Future<SettingsState> build() async {
    final saved = await ref.watch(settingsRepositoryProvider).load();
    return SettingsState(
      soundOn: saved.soundOn,
      hapticsOn: saved.hapticsOn,
      languageCode: saved.languageCode,
    );
  }

  Future<void> setSound(bool on) => _update((s) => s.copyWith(soundOn: on));

  Future<void> setHaptics(bool on) => _update((s) => s.copyWith(hapticsOn: on));

  /// `null`: telefonun dili.
  Future<void> setLanguage(String? code) => _update((s) => s.copyWith(languageCode: code));

  Future<void> _update(SettingsState Function(SettingsState) change) async {
    final current = state.value ?? const SettingsState();
    final next = change(current);
    state = AsyncData(next);
    await ref
        .read(settingsRepositoryProvider)
        .save(AppSettings(
          soundOn: next.soundOn,
          hapticsOn: next.hapticsOn,
          languageCode: next.languageCode,
        ));
  }
}
