# Bariyer üretici

Tasarım tuvalindeki (**Mossway – Canlı Tasarım**, "Bölge bariyerleri" levhası)
beş bariyer çizimini Dart'a çevirir. Çıktı:

    lib/features/region/presentation/widgets/barrier_art.dart

Bu dosya **üretilmiştir**; elle düzenlenmez. Bariyer görünümü değişecekse
tasarım tuvali ve `bar.py` güncellenir, sonra:

    python3 tool/barrier_gen/svg2dart.py

- `bar.py` — bariyerlerin SVG tanımları (tuvaldeki `<symbol>`'lerin aynısı).
- `svg2dart.py` — SVG alt kümesini (`path`, `rect`, `circle`, `ellipse`, `g`
  dönüşümleri) Dart çizim çağrılarına çevirir; renkleri `MwColors` sabitleriyle
  eşler, bulamadığını `Color(0xFF…)` olarak yazar.

Çevrim, yolları `SvgPath` (bkz. `lib/core/painting/svg_path.dart`) ile aynı yol
metninden okur; böylece tasarımla koddaki çizim birebir aynı kalır.
