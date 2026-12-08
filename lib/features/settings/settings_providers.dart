import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/haptics_service.dart';
import '../../core/services/service_providers.dart';
import '../../core/services/sound_service.dart';
import '../../core/storage/storage_providers.dart';
import 'data/stored_settings_repository.dart';
import 'domain/settings_repository.dart';
import 'presentation/settings_view_model.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => StoredSettingsRepository(ref.watch(keyValueStoreProvider)),
);

/// Ayarlara göre titreşim: kapalıysa sessiz sürüm verilir. Oyun bunu kullanır.
final effectiveHapticsProvider = Provider<HapticsService>((ref) {
  final on = ref.watch(settingsViewModelProvider).value?.hapticsOn ?? true;
  return on ? ref.watch(hapticsServiceProvider) : const SilentHapticsService();
});

/// Ayarlara göre ses: kapalıysa sessiz sürüm verilir.
final effectiveSoundProvider = Provider<SoundService>((ref) {
  final on = ref.watch(settingsViewModelProvider).value?.soundOn ?? true;
  return on ? ref.watch(soundServiceProvider) : const SilentSoundService();
});
