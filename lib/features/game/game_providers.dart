import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'domain/drag_route.dart';
import 'domain/hint_finder.dart';
import 'domain/move_validator.dart';
import 'domain/path_engine.dart';

final pathEngineProvider = Provider<PathEngine>(
  (ref) => const PathEngine(MoveValidator.standard()),
);

final hintFinderProvider = Provider<HintFinder>((ref) => const HintFinder());

final dragRouteProvider = Provider<DragRoute>((ref) => const DragRoute());
