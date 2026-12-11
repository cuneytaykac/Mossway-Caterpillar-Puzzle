/// Kilitli bir bölgenin yolunu kapatan engel.
///
/// Her kural bölgesi, öğreteceği kuralın malzemesinden yapılır: oyuncu bölge
/// açılmadan önce kuralın malzemesini engelde görür. Kural getirmeyen
/// bölgelerde nötr diken çalısı kullanılır.
enum BarrierKind {
  /// Kural getirmeyen bölgelerin varsayılan engeli.
  thorn,

  /// Çitler: çapraz çakılmış tahta çit.
  fence,

  /// Kütük tünelleri: yola devrilmiş, içi oyuk kütük.
  log,

  /// Kaygan yapraklar: çiyden sarkmış yaprak perdesi.
  dew,

  /// Kıvrık yapraklar: düğümlenmiş sarmaşık.
  vine,
}
