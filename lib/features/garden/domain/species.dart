/// Bahçede toplanan gerçek kelebek türleri. Her 3 bölümde sıradaki tür gelir;
/// 200 bölümde 66 kelebek kazanılır ve hiçbiri tekrar etmez. İlk 12 tür ilk
/// sürümden gelir; sonrakiler dünyanın farklı bölgelerinden sırayla gelir.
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
  orangeTip('Anthocharis cardamines', '4–5 cm'),
  apollo('Parnassius apollo', '6,5–9 cm'),
  glasswing('Greta oto', '5,5–6 cm'),
  rajahBrooke('Trogonoptera brookiana', '15–17 cm'),
  plainTiger('Danaus chrysippus', '7–8 cm'),
  zebraLongwing('Heliconius charithonia', '7–10 cm'),
  purpleEmperor('Apatura iris', '6–8,5 cm'),
  ulysses('Papilio ulysses', '10,5–14 cm'),
  citrusSwallowtail('Papilio demodocus', '8–12 cm'),
  owl('Caligo memnon', '11–15 cm'),
  leafwing('Kallima inachus', '8,5–11 cm'),
  marbledWhite('Melanargia galathea', '4,5–5,5 cm'),
  malachite('Siproeta stelenes', '8,5–10 cm'),
  cairnsBirdwing('Ornithoptera euphorion', '12–15 cm'),
  twoTailedPasha('Charaxes jasius', '7,5–8,5 cm'),
  buckeye('Junonia coenia', '4–7 cm'),
  greatEggfly('Hypolimnas bolina', '7–11 cm'),
  mocker('Papilio dardanus', '9–11 cm'),
  smallTortoiseshell('Aglais urticae', '4,5–6 cm'),
  julia('Dryas iulia', '8–9 cm'),
  paperKite('Idea leuconoe', '12–14 cm'),
  cleopatra('Gonepteryx cleopatra', '5–7 cm'),
  tigerSwallowtail('Papilio glaucus', '8–14 cm'),
  blueTriangle('Graphium sarpedon', '8–9 cm'),
  gaudyCommodore('Precis octavia', '5–6,5 cm'),
  mourningCloak('Nymphalis antiopa', '6–10 cm'),
  commonMormon('Papilio polytes', '9–10 cm'),
  comma('Polygonia c-album', '4,5–6,5 cm'),
  eightyEight('Diaethria clymena', '3–4 cm'),
  queenAlexandra('Ornithoptera alexandrae', '17–28 cm'),
  bluePansy('Junonia orithya', '4–5 cm'),
  silverWashed('Argynnis paphia', '5,5–7 cm'),
  pipevineSwallowtail('Battus philenor', '7–13 cm'),
  blueTiger('Tirumala limniace', '8–10 cm'),
  southernFestoon('Zerynthia polyxena', '4,5–5 cm'),
  gulfFritillary('Dione vanillae', '6,5–9,5 cm'),
  redLacewing('Cethosia biblis', '8–9 cm'),
  africanGiant('Papilio antimachus', '18–23 cm'),
  adonisBlue('Polyommatus bellargus', '3–4 cm'),
  cracker('Hamadryas feronia', '7–8 cm'),
  parisPeacock('Papilio paris', '9–13 cm'),
  smallCopper('Lycaena phlaeas', '2,5–3,5 cm'),
  viceroy('Limenitis archippus', '5–8 cm'),
  commonCrow('Euploea core', '8–9,5 cm'),
  mapButterfly('Araschnia levana', '3–4 cm'),
  queen('Danaus gilippus', '7–9 cm'),
  japaneseEmperor('Sasakia charonda', '7,5–10 cm'),
  speckledWood('Pararge aegeria', '3–4,5 cm'),
  cloudlessSulphur('Phoebis sennae', '5–8 cm'),
  jezebel('Delias eucharis', '6,5–8 cm'),
  largeCopper('Lycaena dispar', '3–4 cm'),
  tailedJay('Graphium agamemnon', '8,5–10 cm'),
  blackVeinedWhite('Aporia crataegi', '5,5–7 cm'),
  commonRose('Pachliopta aristolochiae', '8–11 cm'),
  greenHairstreak('Callophrys rubi', '2,5–3 cm');

  const Species(this.latin, this.wingspan);

  /// Bilimsel ad (her dilde aynı).
  final String latin;

  /// Kanat açıklığı (yaklaşık).
  final String wingspan;

  /// Bütün bahçeler boyunca [index]. kelebeğin türü.
  static Species ofIndex(int index) => values[index % values.length];
}
