import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'haptics_service.dart';
import 'sound_service.dart';

final hapticsServiceProvider =
    Provider<HapticsService>((ref) => const SystemHapticsService());

final soundServiceProvider = Provider<SoundService>((ref) {
  final service = AudioplayersSoundService();
  ref.onDispose(service.dispose);
  return service;
});
