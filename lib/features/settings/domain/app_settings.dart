/// Oyuncunun tercihleri.
final class AppSettings {
  const AppSettings({this.soundOn = true, this.hapticsOn = true, this.languageCode});

  final bool soundOn;
  final bool hapticsOn;

  /// Seçilen dil kodu (ör. "de"); `null` ise telefonun dili kullanılır.
  final String? languageCode;
}
