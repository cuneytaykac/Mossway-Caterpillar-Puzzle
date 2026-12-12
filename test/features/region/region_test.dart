import 'package:flutter_test/flutter_test.dart';
import 'package:mossway/features/level/domain/cell.dart';
import 'package:mossway/features/level/domain/level.dart';
import 'package:mossway/features/region/domain/barrier_kind.dart';
import 'package:mossway/features/region/domain/region.dart';

/// Kuralları verilen, 200 bölümlük sahte paket. Gerçek pakette kurallar
/// 21 (çit), 41 (tünel), 81 (kaygan) ve 121 (kıvrık) bölümlerinde başlar.
List<Level> _pack() => [
      for (var id = 1; id <= 200; id++)
        Level(
          id: id,
          size: 4,
          numbers: const [Cell(0, 0), Cell(3, 3)],
          solution: const [],
          rules: {
            LevelRule.numbers,
            if (id >= 21) LevelRule.walls,
            if (id >= 41) LevelRule.tunnel,
            if (id >= 81) LevelRule.slip,
            if (id >= 121) LevelRule.curl,
          },
        ),
    ];

void main() {
  final pack = _pack();

  group('bölge aritmetiği', () {
    test('bölümler onluk bölgelere düşer', () {
      expect(Regions.indexOf(1), 1);
      expect(Regions.indexOf(10), 1);
      expect(Regions.indexOf(11), 2);
      expect(Regions.indexOf(200), 20);
    });

    test('200 bölüm 20 bölge eder', () => expect(Regions.count(200), 20));

    test('bölgenin ilk ve son bölümü', () {
      const region = Region(index: 3);
      expect(region.firstLevel, 21);
      expect(region.lastLevel, 30);
      expect(region.unlockedBy, 20);
    });
  });

  group('kilit', () {
    test('ilk bölge her zaman açık', () {
      expect(const Region(index: 1).isUnlocked(0), isTrue);
    });

    test('bölge, kendinden önceki bölüm bitmeden açılmaz', () {
      const region = Region(index: 3);
      expect(region.isUnlocked(19), isFalse);
      expect(region.isUnlocked(20), isTrue);
      expect(region.isUnlocked(25), isTrue);
    });

    test('bölgede bitirilen bölüm sayısı 0 ile 10 arasında kalır', () {
      const region = Region(index: 2);
      expect(region.completedCount(10), 0);
      expect(region.completedCount(17), 7);
      expect(region.completedCount(200), 10);
    });
  });

  group('kurallar ve bariyerler', () {
    test('kural, ilk kez görüldüğü bölgeye yazılır', () {
      expect(Regions.newRuleIn(1, pack), isNull);
      expect(Regions.newRuleIn(2, pack), isNull);
      expect(Regions.newRuleIn(3, pack), LevelRule.walls);
      expect(Regions.newRuleIn(4, pack), isNull);
      expect(Regions.newRuleIn(5, pack), LevelRule.tunnel);
      expect(Regions.newRuleIn(9, pack), LevelRule.slip);
      expect(Regions.newRuleIn(13, pack), LevelRule.curl);
    });

    test('her kural kendi malzemesinden bir bariyer getirir', () {
      expect(Regions.at(3, pack).barrier, BarrierKind.fence);
      expect(Regions.at(5, pack).barrier, BarrierKind.log);
      expect(Regions.at(9, pack).barrier, BarrierKind.dew);
      expect(Regions.at(13, pack).barrier, BarrierKind.vine);
    });

    test('kuralsız bölgelerde diken çalısı', () {
      expect(Regions.at(2, pack).barrier, BarrierKind.thorn);
      expect(Regions.at(20, pack).barrier, BarrierKind.thorn);
    });
  });

  group('bölge açılışı', () {
    test('onuncu bölüm bitince sıradaki bölge açılır', () {
      expect(Regions.openedBy(20, pack)?.index, 3);
      expect(Regions.openedBy(40, pack)?.newRule, LevelRule.tunnel);
    });

    test('bölge ortasında bölüm bitirmek bölge açmaz', () {
      expect(Regions.openedBy(19, pack), isNull);
      expect(Regions.openedBy(21, pack), isNull);
    });

    test('son bölümden sonra açılacak bölge yok', () {
      expect(Regions.openedBy(200, pack), isNull);
    });
  });

  test('bölüm kilidi bölgesinin kilidine bağlı', () {
    expect(Regions.isLevelUnlocked(21, 19, pack), isFalse);
    expect(Regions.isLevelUnlocked(21, 20, pack), isTrue);
    expect(Regions.isLevelUnlocked(30, 20, pack), isTrue);
    expect(Regions.isLevelUnlocked(31, 20, pack), isFalse);
  });
}
