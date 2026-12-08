/// Cihazda küçük değerleri saklayan depo. Uygulamanın geri kalanı yalnızca bu
/// arayüzü bilir; testte bellekteki sürüm verilir.
abstract interface class KeyValueStore {
  Future<int?> getInt(String key);

  Future<void> setInt(String key, int value);

  Future<bool?> getBool(String key);

  Future<void> setBool(String key, bool value);

  Future<String?> getString(String key);

  /// `null` değeri anahtarı siler.
  Future<void> setString(String key, String? value);
}

/// Testler ve önizleme için bellekte tutan sürüm.
final class InMemoryKeyValueStore implements KeyValueStore {
  final Map<String, Object> _values = {};

  @override
  Future<int?> getInt(String key) async => _values[key] as int?;

  @override
  Future<void> setInt(String key, int value) async {
    _values[key] = value;
  }

  @override
  Future<bool?> getBool(String key) async => _values[key] as bool?;

  @override
  Future<void> setBool(String key, bool value) async {
    _values[key] = value;
  }

  @override
  Future<String?> getString(String key) async => _values[key] as String?;

  @override
  Future<void> setString(String key, String? value) async {
    if (value == null) {
      _values.remove(key);
    } else {
      _values[key] = value;
    }
  }
}
