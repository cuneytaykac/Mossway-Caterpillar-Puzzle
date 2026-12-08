import 'dart:io';
import 'dart:math';

import 'package:level_gen/level_gen.dart';

/// Kullanım (tool/level_gen klasöründe):
///   dart run bin/level_gen.dart [--seed=7] [--out=../../assets/levels/pack_01.json]
void main(List<String> args) {
  final options = _parse(args);
  final seed = int.tryParse(options['seed'] ?? '') ?? 7;
  final out = options['out'] ?? '../../assets/levels/pack_01.json';

  final watch = Stopwatch()..start();
  final levels = PackBuilder(buildDefaultPipeline()).build(
    pack01,
    Random(seed),
    onProgress: stdout.writeln,
  );

  _verify(levels);

  final file = File(out);
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(const PackWriter().encode(levels, seed: seed));
  stdout.writeln(
    '${levels.length} bölüm yazıldı: ${file.path} '
    '(${watch.elapsedMilliseconds} ms, tohum $seed)',
  );
}

/// Yazmadan önce son güvence: her bölüm tek çözümlü ve çözümü geçerli.
void _verify(List<GeneratedLevel> levels) {
  const solver = BacktrackingSolver();
  const checker = SolutionChecker();
  for (var i = 0; i < levels.length; i++) {
    final level = levels[i];
    final ok = checker.isValid(level.puzzle, level.solution) &&
        solver.solve(level.puzzle).isUnique;
    if (!ok) {
      stderr.writeln('Bölüm ${i + 1} doğrulanamadı.');
      exit(1);
    }
  }
}

Map<String, String> _parse(List<String> args) => {
      for (final arg in args)
        if (arg.startsWith('--') && arg.contains('='))
          arg.substring(2, arg.indexOf('=')): arg.substring(arg.indexOf('=') + 1),
    };
