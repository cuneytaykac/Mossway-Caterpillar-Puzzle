import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

/// Ayarlar ekranının durumu.
@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(true) bool soundOn,
    @Default(true) bool hapticsOn,

    /// Seçilen dil; `null` ise telefonun dili.
    String? languageCode,
  }) = _SettingsState;
}
