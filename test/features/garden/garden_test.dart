import 'package:flutter_test/flutter_test.dart';
import 'package:tirtil/features/garden/domain/garden.dart';

void main() {
  test('kelebek yokken 1. bahçe boş; ilk yuva 3. bölümle gelir', () {
    final g = Garden.forButterflies(0);
    expect(g.number, 1);
    expect(g.filled, 0);
    expect(g.slots, hasLength(12));
    expect(g.slots.first.isOpen, isFalse);
    expect(g.slots.first.unlockLevel, 3);
    expect(g.slots.last.unlockLevel, 36);
  });

  test('7 kelebekte ilk 7 yuva açık, 8. yuva 24. bölümle gelir', () {
    final g = Garden.forButterflies(7);
    expect(g.filled, 7);
    expect(g.slots.where((s) => s.isOpen), hasLength(7));
    expect(g.slots[7].unlockLevel, 24);
  });

  test('12 kelebekte 1. bahçe dolu kalır, 13. kelebekle 2. bahçe başlar', () {
    expect(Garden.forButterflies(12).number, 1);
    expect(Garden.forButterflies(12).filled, 12);
    final second = Garden.forButterflies(13);
    expect(second.number, 2);
    expect(second.filled, 1);
    expect(second.slots.first.index, 12);
    expect(second.slots.first.unlockLevel, 39);
  });
}
