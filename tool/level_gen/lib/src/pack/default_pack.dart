import 'dart:math';

import '../clues/clue_strategy.dart';
import '../model/generated_level.dart';
import '../uniqueness/uniqueness_enforcer.dart';
import 'tier_spec.dart';

/// Mossway paketi: 200 bölüm, her bölüm kendi tarifiyle.
///
/// **Üçlü dalga.** Bölümler üçerli gruplanır: kolay → orta → zor. Üçüncü
/// bölüm kelebek verir; en zor bölümün ardından ödül, sonra yine kolay bir
/// bölüm gelir. Her üçlü bir öncekinden biraz daha zor başlar.
///
/// | Bölüm   | Bölüm konusu                         |
/// |---------|--------------------------------------|
/// | 1–3     | Öğretici (4×4)                       |
/// | 4–20    | Sayılar                              |
/// | 21–40   | Çitler (21–23 tanıtım)               |
/// | 41–60   | Kütük tüneli (41–43 tanıtım)         |
/// | 61–80   | Çit + tünel karışık                  |
/// | 81–100  | Kaygan yaprak (81–83 tanıtım)        |
/// | 101–120 | Karışık (kaygan dahil)               |
/// | 121–140 | Kıvrık yaprak (121–123 tanıtım)      |
/// | 141–200 | Hepsi karışık                        |
///
/// Tanıtım bölümleri küçük tahtada ve en kolay adaydan seçilir. 8×8 tahtalar
/// 61. bölümden sonra yalnızca üçlünün zor bölümünde, giderek sıklaşarak çıkar.
final List<TierSpec> pack01 = [
  for (var id = 1; id <= levelCount; id++) specFor(id),
];

const int levelCount = 200;

enum Chapter { tutorial, numbers, walls, tunnel, mixA, slip, mixB, curl, mixC }

/// Tek kuralı tanıtan bölüm konularının başladığı bölüm.
const Map<Chapter, int> chapterStart = {
  Chapter.walls: 21,
  Chapter.tunnel: 41,
  Chapter.mixA: 61,
  Chapter.slip: 81,
  Chapter.mixB: 101,
  Chapter.curl: 121,
  Chapter.mixC: 141,
};

Chapter chapterOf(int id) {
  if (id <= 3) return Chapter.tutorial;
  if (id <= 20) return Chapter.numbers;
  if (id <= 40) return Chapter.walls;
  if (id <= 60) return Chapter.tunnel;
  if (id <= 80) return Chapter.mixA;
  if (id <= 100) return Chapter.slip;
  if (id <= 120) return Chapter.mixB;
  if (id <= 140) return Chapter.curl;
  return Chapter.mixC;
}

/// Bölümün üçlü içindeki yeri: 1, 4, 7… kolay; 2, 5, 8… orta; 3, 6, 9… zor.
LevelTier roleOf(int id) => LevelTier.values[(id - 1) % 3];

const _singleRuleChapters = {
  Chapter.walls,
  Chapter.tunnel,
  Chapter.slip,
  Chapter.curl,
};

/// Yeni kuralın ilk üç bölümü: kolay, küçük tahta.
bool isIntro(int id) {
  final chapter = chapterOf(id);
  return _singleRuleChapters.contains(chapter) &&
      id < chapterStart[chapter]! + 3;
}

enum _Feature { walls, tunnel, slip, curl }

/// Karışık bölümlerde sırayla dönen kural ikilileri.
const _mixA = [
  [_Feature.walls, _Feature.tunnel],
];
const _mixB = [
  [_Feature.walls, _Feature.tunnel],
  [_Feature.slip, _Feature.walls],
  [_Feature.slip, _Feature.tunnel],
];
const _mixC = [
  [_Feature.curl, _Feature.walls],
  [_Feature.slip, _Feature.curl],
  [_Feature.curl, _Feature.tunnel],
  [_Feature.slip, _Feature.walls],
  [_Feature.walls, _Feature.tunnel],
  [_Feature.slip, _Feature.tunnel],
];

/// Tünel bir ipucu değil, yola kazılır; bu yüzden burada yok.
const _clueOf = {
  _Feature.walls: ClueKind.wall,
  _Feature.slip: ClueKind.slip,
  _Feature.curl: ClueKind.curl,
};

int sizeOf(int id) {
  final chapter = chapterOf(id);
  final role = roleOf(id);
  if (chapter == Chapter.tutorial) return 4;
  if (chapter == Chapter.numbers) {
    return switch (role) {
      LevelTier.easy => 5,
      LevelTier.medium => id < 12 ? 5 : 6,
      LevelTier.hard => 6,
    };
  }
  if (isIntro(id)) {
    return chapter == Chapter.walls ? 5 : 6;
  }
  if (chapter == Chapter.walls || chapter == Chapter.tunnel) {
    return role == LevelTier.hard ? 7 : 6;
  }
  if (role == LevelTier.easy) return id < 171 ? 6 : 7;
  if (role == LevelTier.medium) return 7;
  final trio = (id - 1) ~/ 3;
  final big = switch (chapter) {
    Chapter.mixA => trio % 3 == 0,
    Chapter.slip || Chapter.curl => trio.isEven,
    Chapter.mixB => trio % 3 != 0,
    _ => id >= 171 || trio % 3 != 0,
  };
  return big ? 8 : 7;
}

/// Kıvrık bölümlerinin hangilerinde tünel de çıkar: zor olanların hepsinde,
/// ortaların yarısında. Böylece kütük tünelleri 121-140 arasında kaybolmaz.
bool _curlCarriesTunnel(int id, LevelTier role, bool intro) =>
    !intro &&
    (role == LevelTier.hard || (role == LevelTier.medium && (id ~/ 3).isEven));

TierSpec specFor(int id) {
  final chapter = chapterOf(id);
  final role = roleOf(id);
  final size = sizeOf(id);
  final cells = size * size;
  final intro = isIntro(id);
  final name = '${id.toString().padLeft(3, '0')} ${chapter.name} '
      '${role.name} ${size}x$size';

  if (chapter == Chapter.tutorial) {
    return TierSpec(
      name: name,
      count: 1,
      size: size,
      minInteriorNumbers: 1,
      maxInteriorNumbers: 1,
      clueWeights: const {ClueKind.number: 1},
      limits: const ClueLimits(maxNumbers: 5),
      candidatesPerLevel: 5,
      pick: Pick.easiest,
    );
  }

  final pick = intro
      ? Pick.easiest
      : switch (role) {
          LevelTier.easy => Pick.easiest,
          LevelTier.medium => Pick.middle,
          LevelTier.hard => Pick.hardest,
        };
  final tier = intro ? LevelTier.easy : role;
  final candidates = intro ? 4 : (size < 8 ? 3 : 2);
  final sparse = role == LevelTier.hard && !intro;

  if (chapter == Chapter.numbers) {
    return TierSpec(
      name: name,
      count: 1,
      size: size,
      minInteriorNumbers: size == 6 && !sparse ? 2 : 1,
      maxInteriorNumbers: size == 6 && !sparse ? 3 : 2,
      clueWeights: const {ClueKind.number: 1},
      limits: ClueLimits(
        maxNumbers: sparse ? max(6, cells ~/ 5) : max(7, cells ~/ 4),
      ),
      candidatesPerLevel: candidates,
      pick: pick,
      tier: tier,
    );
  }

  final List<_Feature> features;
  final weights = <ClueKind, int>{ClueKind.number: 1};
  switch (chapter) {
    case Chapter.walls:
    case Chapter.tunnel:
    case Chapter.slip:
    case Chapter.curl:
      final main = _Feature.values.byName(chapter.name);
      features = [main];
      if (_clueOf[main] case final kind?) weights[kind] = 3;
      // Eski kurallar orta ve zor bölümlerde ara sıra yeniden görünür.
      if (!intro && role != LevelTier.easy) {
        final extras = switch (chapter) {
          Chapter.tunnel || Chapter.slip => [ClueKind.wall],
          // Kıvrık bölümüne tünel de giriyorsa üç kuralda kalsın (dört kural
          // finale özel); çit ve kaygan dönüşümlü gelsin ki ikisi de kaybolmasın.
          Chapter.curl when _curlCarriesTunnel(id, role, intro) =>
            [role == LevelTier.hard ? ClueKind.slip : ClueKind.wall],
          Chapter.curl => [ClueKind.wall, ClueKind.slip],
          _ => <ClueKind>[],
        };
        for (final kind in extras) {
          weights[kind] = 1;
        }
      }
    default:
      final table = switch (chapter) {
        Chapter.mixA => _mixA,
        Chapter.mixB => _mixB,
        _ => _mixC,
      };
      features = table[(id - 1) % table.length];
      // Final: son bölgenin zor bölümlerinde dört kural bir arada.
      if (id >= 191 && (role == LevelTier.hard || id == 200)) {
        features = _Feature.values;
      }
      for (final f in features) {
        if (_clueOf[f] case final kind?) weights[kind] = 2;
      }
  }

  // Tünel sayısı: tek kurallı bölümün orta/zor bölümlerinde 2, diğerlerinde 1.
  var tunnels = 0;
  if (features.contains(_Feature.tunnel)) {
    tunnels = features.length > 1 || role == LevelTier.easy || intro || size < 6 ? 1 : 2;
  }
  // Kaygan bölümlerinin bazı zor bölümlerinde tünel de çıkar.
  if (chapter == Chapter.slip && role == LevelTier.hard && !intro && (id ~/ 3).isEven) {
    tunnels = 1;
  }
  // Kıvrık bölgesinde de tünel dolaşsın: 121-140 arasında kaybolmasın.
  if (chapter == Chapter.curl && _curlCarriesTunnel(id, role, intro)) {
    tunnels = 1;
  }

  final atLeast = features.length == 1 ? 2 : 1;
  final quarter = cells ~/ 4;
  return TierSpec(
    name: name,
    count: 1,
    size: size,
    minInteriorNumbers: sparse ? 1 : (size >= 6 ? 2 : 1),
    maxInteriorNumbers: sparse ? 2 : (size >= 6 ? 3 : 2),
    clueWeights: weights,
    limits: ClueLimits(
      maxNumbers: sparse ? max(5, cells ~/ 7) : max(5, cells ~/ 5),
      maxWalls: weights.containsKey(ClueKind.wall) ? quarter : 0,
      maxSlip: weights.containsKey(ClueKind.slip) ? quarter ~/ 2 : 0,
      maxCurl: weights.containsKey(ClueKind.curl) ? quarter ~/ 2 : 0,
    ),
    minWalls: features.contains(_Feature.walls) ? atLeast : 0,
    minSlip: features.contains(_Feature.slip) ? atLeast : 0,
    minCurl: features.contains(_Feature.curl) ? atLeast : 0,
    tunnels: tunnels,
    candidatesPerLevel: candidates,
    pick: pick,
    tier: tier,
  );
}
