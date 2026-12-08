import '../../../core/storage/key_value_store.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

final class StoredSettingsRepository implements SettingsRepository {
  const StoredSettingsRepository(this.store);

  final KeyValueStore store;

  static const _soundKey = 'settings.sound';
  static const _hapticsKey = 'settings.haptics';
  static const _languageKey = 'settings.language';

  @override
  Future<AppSettings> load() async => AppSettings(
        soundOn: await store.getBool(_soundKey) ?? true,
        hapticsOn: await store.getBool(_hapticsKey) ?? true,
        languageCode: await store.getString(_languageKey),
      );

  @override
  Future<void> save(AppSettings settings) async {
    await store.setBool(_soundKey, settings.soundOn);
    await store.setBool(_hapticsKey, settings.hapticsOn);
    await store.setString(_languageKey, settings.languageCode);
  }
}
