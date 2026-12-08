import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Verilen aralıkla artan sayaç. Döngülü animasyonlar bunu dinleyip
/// `TweenAnimationBuilder`'ı her turda yeniden başlatır; böylece
/// `StatefulWidget` ya da `AnimationController` gerekmez.
final pulseProvider = StreamProvider.autoDispose.family<int, Duration>(
  (ref, every) => Stream<int>.periodic(every, (i) => i + 1),
);
