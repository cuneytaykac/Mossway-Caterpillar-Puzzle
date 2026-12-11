import 'dart:math';

import '../model/grid.dart';

/// Tünelli yol: yol ve tünellerin iki yönlü eşleşmesi (`tunnels[a] == b`).
typedef TunneledPath = ({List<int> path, Map<int, int> tunnels});

/// Hazır bir yola kütük tünelleri kazar.
///
/// Yöntem: yol bir yerinden (i) kesilir ve kuyruğu ters çevrilir. Böylece
/// kesilen hücre ile eski son hücre arka arkaya gelir; aralarına tünel konur.
/// Yol yine her hücreden bir kez geçer, yalnızca bu iki hücre arasında "atlar".
/// İkinci tünel ilkinden sonraki kısımda kazılır; ters çevirme eski tünelin iki
/// ucunu ayırmaz (ters çevrilen parçada da arka arkaya kalırlar).
final class TunnelDigger {
  const TunnelDigger({this.minDistance = 3, this.triesPerTunnel = 60});

  /// Tünel uçları arasındaki en az kare uzaklığı (yan yana tünel anlamsız).
  final int minDistance;
  final int triesPerTunnel;

  /// [count] tünel kazılamazsa `null`.
  TunneledPath? dig(Grid grid, List<int> path, int count, Random random) {
    var current = path;
    final tunnels = <int, int>{};
    for (var t = 0; t < count; t++) {
      var dug = false;
      for (var attempt = 0; attempt < triesPerTunnel && !dug; attempt++) {
        final after = tunnels.keys.fold<int>(0, (m, c) => max(m, current.indexOf(c)));
        final low = max(2, after + 1);
        final high = current.length - 4;
        if (low >= high) return null;
        final i = low + random.nextInt(high - low);
        final a = current[i];
        final b = current.last;
        final distance = (grid.rowOf(a) - grid.rowOf(b)).abs() + (grid.colOf(a) - grid.colOf(b)).abs();
        if (distance < minDistance || tunnels.containsKey(a) || tunnels.containsKey(b)) continue;
        final next = [...current.sublist(0, i + 1), ...current.sublist(i + 1).reversed];
        if (tunnels.containsKey(next.last)) continue;
        current = next;
        tunnels[a] = b;
        tunnels[b] = a;
        dug = true;
      }
      if (!dug) return null;
    }
    return (path: current, tunnels: tunnels);
  }
}
