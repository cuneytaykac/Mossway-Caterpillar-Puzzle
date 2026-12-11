/// Ekran adresleri tek yerde; adres değişirse yalnızca burası değişir.
abstract final class AppRoutes {
  static const home = '/';

  static const settings = '/settings';

  static const garden = '/garden';

  static const removeAds = '/remove-ads';

  static const splash = '/splash';

  /// Yalnızca hata ayıklama sürümünde: bütün bölümler, kurallar ve kelebekler.
  static const dev = '/dev';

  static String level(int id) => '/level/$id';

  /// Yeni açılan bölgenin duyuru ekranı.
  static String region(int index) => '/region/$index';

  static String complete(int id) => '/level/$id/complete';
}
