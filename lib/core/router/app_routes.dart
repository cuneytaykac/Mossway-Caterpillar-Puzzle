/// Ekran adresleri tek yerde; adres değişirse yalnızca burası değişir.
abstract final class AppRoutes {
  static const home = '/';

  static const settings = '/settings';

  static const garden = '/garden';

  static String level(int id) => '/level/$id';

  static String complete(int id) => '/level/$id/complete';
}
