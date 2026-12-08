import 'package:audioplayers/audioplayers.dart';

enum SoundEffect {
  /// Her yenen yaprakta, çok kısa.
  step('sounds/step.wav', 0.35),

  /// Böğürtlen yenince.
  berry('sounds/berry.wav', 0.7),

  /// Reddedilen hamlede.
  reject('sounds/reject.wav', 0.6),

  /// Bölüm bitince.
  complete('sounds/complete.wav', 0.8);

  const SoundEffect(this.asset, this.volume);

  /// `assets/` klasörüne göre yol.
  final String asset;
  final double volume;
}

/// Ses efektleri. Oyunun geri kalanı yalnızca bu arayüzü bilir.
abstract interface class SoundService {
  Future<void> play(SoundEffect effect);

  Future<void> dispose();
}

/// audioplayers ile çalan sürüm (Adapter). Her efekt için tek oynatıcı;
/// telefon sessizdeyken çalmaz, arkada çalan müziği kesmez.
final class AudioplayersSoundService implements SoundService {
  AudioplayersSoundService();

  final Map<SoundEffect, AudioPlayer> _players = {};

  static final _context = AudioContextConfig(
    respectSilence: true,
    focus: AudioContextConfigFocus.mixWithOthers,
  ).build();

  @override
  Future<void> play(SoundEffect effect) async {
    final player = _players.putIfAbsent(effect, AudioPlayer.new);
    try {
      await player.stop();
      await player.play(
        AssetSource(effect.asset),
        volume: effect.volume,
        mode: PlayerMode.lowLatency,
        ctx: _context,
      );
    } catch (_) {
      // Ses çalınamazsa oyun etkilenmesin.
    }
  }

  @override
  Future<void> dispose() async {
    for (final player in _players.values) {
      await player.dispose();
    }
    _players.clear();
  }
}

final class SilentSoundService implements SoundService {
  const SilentSoundService();

  @override
  Future<void> play(SoundEffect effect) async {}

  @override
  Future<void> dispose() async {}
}
