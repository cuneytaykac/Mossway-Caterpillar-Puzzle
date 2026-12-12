import 'package:flutter_test/flutter_test.dart';
import 'package:mossway/features/progress/domain/progress.dart';

void main() {
  test('her 3 bölümde bir kelebek kazanılır', () {
    expect(const Progress(highestCompleted: 7).butterflies, 2);
    expect(Progress.earnsButterfly(9), isTrue);
    expect(const Progress(highestCompleted: 4).completing(2).highestCompleted, 4);
  });
}
