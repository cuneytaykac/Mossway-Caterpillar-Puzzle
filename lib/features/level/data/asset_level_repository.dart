import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/level.dart';
import '../domain/level_repository.dart';
import 'level_dto.dart';

/// Bölümleri uygulamanın içindeki JSON paketinden okur.
final class AssetLevelRepository implements LevelRepository {
  const AssetLevelRepository({
    this.bundle,
    this.assetPath = 'assets/levels/pack_01.json',
  });

  final AssetBundle? bundle;
  final String assetPath;

  @override
  Future<List<Level>> loadPack() async {
    final raw = await (bundle ?? rootBundle).loadString(assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return LevelPackDto.fromJson(json).toDomain();
  }
}
