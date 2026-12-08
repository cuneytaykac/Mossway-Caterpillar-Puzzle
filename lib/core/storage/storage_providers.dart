import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'key_value_store.dart';
import 'shared_prefs_store.dart';

/// Somut depo yalnızca burada seçilir; testte `overrides` ile değiştirilir.
final keyValueStoreProvider = Provider<KeyValueStore>((ref) => SharedPrefsStore());
