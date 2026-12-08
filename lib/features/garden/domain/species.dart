/// Bahçede toplanan gerçek kelebek türleri. Her 3 bölümde sıradaki tür gelir;
/// 12 tür bitince sonraki bahçede liste baştan başlar.
enum Species {
  monarch('Danaus plexippus', '9–10 cm'),
  blueMorpho('Morpho peleides', '9,5–12 cm'),
  swallowtail('Papilio machaon', '6,5–8,5 cm'),
  peacock('Aglais io', '5–5,5 cm'),
  paintedLady('Vanessa cardui', '5–6 cm'),
  redAdmiral('Vanessa atalanta', '5–6 cm'),
  brimstone('Gonepteryx rhamni', '5,5–6 cm'),
  largeWhite('Pieris brassicae', '5,5–6,5 cm'),
  commonBlue('Polyommatus icarus', '2,5–3,5 cm'),
  scarceSwallowtail('Iphiclides podalirius', '6–8 cm'),
  cloudedYellow('Colias croceus', '4,5–5,5 cm'),
  orangeTip('Anthocharis cardamines', '4–5 cm');

  const Species(this.latin, this.wingspan);

  /// Bilimsel ad (her dilde aynı).
  final String latin;

  /// Kanat açıklığı (yaklaşık).
  final String wingspan;

  /// Bütün bahçeler boyunca [index]. kelebeğin türü.
  static Species ofIndex(int index) => values[index % values.length];
}
