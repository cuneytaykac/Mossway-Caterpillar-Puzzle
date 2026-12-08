import 'package:flutter/services.dart';

/// Titreşim geri bildirimi. Ayarlardaki anahtar Aşama 4'te buraya bağlanacak.
abstract interface class HapticsService {
  /// Her yenen yaprakta, çok hafif.
  Future<void> step();

  /// Böğürtlen yenince, orta.
  Future<void> berry();

  /// Reddedilen hamlede.
  Future<void> reject();

  /// Bölüm bitince.
  Future<void> success();
}

final class SystemHapticsService implements HapticsService {
  const SystemHapticsService();

  @override
  Future<void> step() => HapticFeedback.selectionClick();

  @override
  Future<void> berry() => HapticFeedback.mediumImpact();

  @override
  Future<void> reject() => HapticFeedback.lightImpact();

  @override
  Future<void> success() => HapticFeedback.heavyImpact();
}

final class SilentHapticsService implements HapticsService {
  const SilentHapticsService();

  @override
  Future<void> step() async {}

  @override
  Future<void> berry() async {}

  @override
  Future<void> reject() async {}

  @override
  Future<void> success() async {}
}
