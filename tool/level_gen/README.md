# level_gen

Mossway oyununun bölüm üreticisi. Oyuna dahil değildir; bilgisayarda çalışır ve
`assets/levels/pack_01.json` dosyasını üretir.

## Çalıştırma

```bash
cd tool/level_gen
dart pub get
dart test                       # bütün testler
dart run bin/level_gen.dart     # 200 bölüm → ../../assets/levels/pack_01.json
dart run bin/level_gen.dart --seed=12 --out=out/deneme.json
```

Aynı tohum (`--seed`) her zaman aynı paketi üretir. Beğenmediğin bir paket
çıkarsa tohumu değiştirip yeniden üret.

## Nasıl çalışır

1. **Yol** (`WarnsdorffPathGenerator`): Izgarayı tam bir kez dolaşan rastgele yol.
   Bölüm tünelliyse `TunnelDigger` yolu bir yerden kesip kuyruğunu ters çevirir;
   kesilen hücre ile eski son hücre arasına kütük tüneli konur.
2. **Sayılar** (`SpacedNumberPlacer`): Yolun başı 1, sonu en büyük sayı, arada birkaç sayı.
3. **Tek çözüm** (`UniquenessEnforcer`): Çözücü ikinci bir çözüm buldukça,
   iki yolun ayrıldığı yere bir ipucu eklenir. İpucu türü gruba göre seçilir:
   sayı (`NumberClue`), çit (`WallClue`), kaygan
   (`SlipClue`: dönülmez) ya da kıvrık (`CurlClue`: düz geçilmez) yaprak.
4. **Zorluk** (`DefaultDifficultyScorer`): Çözücünün emeği, sayı seyrekliği ve ek kurallar.
5. **Paket** (`PackBuilder`): Her bölüm için 2–4 aday üretilir, zorluğa göre
   sıralanır; bölümün rolüne göre en kolayı, ortancası ya da en zoru seçilir.

Paket içeriği `lib/src/pack/default_pack.dart` dosyasında. Her bölümün
kendi tarifi var (`specFor`).

**Üçlü dalga:** Bölümler üçerli gruplanır: kolay → orta → zor. Zor bölüm
kelebek verir (3, 6, 9…). Her üçlü bir öncekinden biraz zor başlar; böylece
zor bölümler sona yığılmaz, oyun boyunca dalgalanır. JSON'daki `tier` alanı
oyundaki "Kolay / Orta / Zor" etiketidir.

| Bölüm | Konu | Not |
|---|---|---|
| 1–3 | Öğretici | 4×4 |
| 4–20 | Sayılar | 5×5 – 6×6 |
| 21–40 | Çitler | 21–23 tanıtım (5×5, kolay) |
| 41–60 | Kütük tüneli | 41–43 tanıtım; arada çit |
| 61–80 | Çit + tünel | zor bölümlerde ara sıra 8×8 |
| 81–100 | Kaygan yaprak | 81–83 tanıtım; arada eski kurallar |
| 101–120 | Karışık | kaygan dahil |
| 121–140 | Kıvrık yaprak | 121–123 tanıtım |
| 141–200 | Hepsi karışık | 171'den sonra her zor bölüm 8×8 |

8×8 yalnızca 60. bölümden sonra ve yalnızca üçlünün zor bölümünde çıkar.

## Yeni kural eklemek (ör. ışınlanma)

Mevcut sınıflar değişmez (açık/kapalı ilkesi):

1. `ClueKind`'a yeni değer ekle.
2. `ClueStrategy`'yi uygulayan yeni sınıf yaz (`lib/src/clues/`).
3. Kuralı `Puzzle`'a ve `BacktrackingSolver` ile `SolutionChecker`'a ekle.
4. `buildDefaultPipeline()` içindeki strateji listesine ekle, `default_pack.dart`'ta
   yeni bir grup tanımla.

## JSON biçimi (format 3)

Hücreler `[satır, sütun]`, 0'dan başlar. Ayrıntı: `lib/src/io/pack_writer.dart`.

```json
{
  "format": 3,
  "seed": 7,
  "levels": [
    {"id": 1, "size": 4, "tier": "easy", "rules": ["numbers"],
     "numbers": [[0,0],[2,1],[3,3]],
     "walls": [[1,2,1,3]],
     "tunnels": [[[0,1],[3,2]]],
     "slip": [[1,1]],
     "curl": [[2,3]],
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
- Üretim yavaşsa: `candidatesPerLevel` değerini 2'ye indir. 8×8 zor bölümlerin
  her biri, tek çözüm denetimi uzun sürdüğü için yarım dakikayı bulabilir;
  bütün paket birkaç on dakika sürebilir.
- "üretilemedi" hatası: `minWalls`, `minSlip`, `minCurl`, `tunnels` ya da
  `limits` çok sıkı demektir.
