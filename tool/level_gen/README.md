# level_gen

Tırtıl oyununun bölüm üreticisi. Oyuna dahil değildir; bilgisayarda çalışır ve
`assets/levels/pack_01.json` dosyasını üretir.

## Çalıştırma

```bash
cd tool/level_gen
dart pub get
dart test                       # bütün testler
dart run bin/level_gen.dart     # 50 bölüm → ../../assets/levels/pack_01.json
dart run bin/level_gen.dart --seed=12 --out=out/deneme.json
```

Aynı tohum (`--seed`) her zaman aynı paketi üretir. Beğenmediğin bir paket
çıkarsa tohumu değiştirip yeniden üret.

## Nasıl çalışır

1. **Yol** (`WarnsdorffPathGenerator`): Izgarayı tam bir kez dolaşan rastgele yol.
2. **Sayılar** (`SpacedNumberPlacer`): Yolun başı 1, sonu en büyük sayı, arada birkaç sayı.
3. **Tek çözüm** (`UniquenessEnforcer`): Çözücü ikinci bir çözüm buldukça,
   iki yolun ayrıldığı yere bir ipucu eklenir. İpucu türü gruba göre seçilir:
   sayı (`NumberClue`), çit (`WallClue`) ya da tek yönlü yaprak (`OneWayClue`).
4. **Zorluk** (`DefaultDifficultyScorer`): Çözücünün emeği, sayı seyrekliği ve ek kurallar.
5. **Paket** (`PackBuilder`): Her grup için 3 kat aday üretilir, zorluğa göre
   sıralanır, kolaydan zora yayılan bir seçim yapılır.

Paket içeriği `lib/src/pack/default_pack.dart` dosyasında:

| Bölüm | Izgara | Kural |
|---|---|---|
| 1–3 | 4×4 | Öğretici (en kolay adaylar) |
| 4–10 | 5×5 | Sayılar |
| 11–20 | 6×6 | Sayılar |
| 21–30 | 6×6 | Çitler (en az 2) |
| 31–40 | 7×7 | Çitler (en az 2) |
| 41–50 | 6×6 | Tek yönlü yapraklar (en az 2) |

## Yeni kural eklemek (ör. ışınlanma)

Mevcut sınıflar değişmez (açık/kapalı ilkesi):

1. `ClueKind`'a yeni değer ekle.
2. `ClueStrategy`'yi uygulayan yeni sınıf yaz (`lib/src/clues/`).
3. Kuralı `Puzzle`'a ve `BacktrackingSolver` ile `SolutionChecker`'a ekle.
4. `buildDefaultPipeline()` içindeki strateji listesine ekle, `default_pack.dart`'ta
   yeni bir grup tanımla.

## JSON biçimi (format 1)

Hücreler `[satır, sütun]`, 0'dan başlar. Ayrıntı: `lib/src/io/pack_writer.dart`.

```json
{
  "format": 1,
  "seed": 7,
  "levels": [
    {"id": 1, "size": 4, "rules": ["numbers"],
     "numbers": [[0,0],[2,1],[3,3]],
     "walls": [[1,2,1,3]],
     "oneWay": [{"cell": [2,2], "dir": "right"}],
     "solution": [[0,0],[0,1], ...],
     "difficulty": 21.4}
  ]
}
```

`numbers` dizisi sıralıdır: ilk eleman 1, ikinci eleman 2 ve böyle devam eder.
`solution` oyunda ipucu göstermek için kullanılır.

## Ayar

- Bölümlerde çok sayı varsa: gruptaki `limits.maxNumbers` değerini düşür ya da
  `clueWeights` içinde çitin ağırlığını artır.
- Üretim yavaşsa: `candidatesPerLevel` değerini 2'ye indir.
- "üretilemedi" hatası: `minWalls`, `minOneWay` ya da `limits` çok sıkı demektir.
