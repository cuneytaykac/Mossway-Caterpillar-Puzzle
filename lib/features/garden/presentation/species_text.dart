import 'package:material_ui/material_ui.dart';

import '../domain/species.dart';

/// Tür adları, yaşadığı yerler ve ilginç bilgiler. Adlar 7 dilde; yaşam
/// alanı ve bilgi Türkçe ile İngilizcede, diğer dillerde İngilizcesi gösterilir.
abstract final class SpeciesText {
  static String _lang(BuildContext context) => Localizations.localeOf(context).languageCode;

  static String name(BuildContext context, Species s) {
    final row = _names[s]!;
    final i = _langs.indexOf(_lang(context));
    return (i < 0 ? null : row[i]) ?? row[1]!;
  }

  static String habitat(BuildContext context, Species s) =>
      (_lang(context) == 'tr' ? _habitatTr : _habitatEn)[s]!;

  static String fact(BuildContext context, Species s) => (_lang(context) == 'tr' ? _factTr : _factEn)[s]!;

  static const _langs = ['tr', 'en', 'de', 'fr', 'es', 'pt', 'it'];

  static const Map<Species, List<String?>> _names = {
    Species.monarch: ['Monark', 'Monarch', 'Monarchfalter', 'Monarque', 'Monarca', 'Monarca', 'Monarca'],
    Species.blueMorpho: ['Mavi Morfo', 'Blue Morpho', 'Blauer Morphofalter', 'Morpho bleu', 'Morfo azul', 'Morfo-azul', 'Morpho blu'],
    Species.swallowtail: ['Kırlangıçkuyruk', 'Swallowtail', 'Schwalbenschwanz', 'Machaon', 'Macaón', 'Rabo-de-andorinha', 'Macaone'],
    Species.peacock: ['Tavus kelebeği', 'Peacock', 'Tagpfauenauge', 'Paon-du-jour', 'Pavo real', 'Pavão-diurno', 'Vanessa io'],
    Species.paintedLady: ['Diken kelebeği', 'Painted Lady', 'Distelfalter', 'Belle-dame', 'Vanesa de los cardos', 'Bela-dama', 'Vanessa del cardo'],
    Species.redAdmiral: ['Atalanta', 'Red Admiral', 'Admiral', 'Vulcain', 'Almirante rojo', 'Almirante-vermelho', 'Vulcano'],
    Species.brimstone: ['Orakkanat', 'Brimstone', 'Zitronenfalter', 'Citron', 'Limonera', 'Borboleta-limão', 'Cedronella'],
    Species.largeWhite: ['Lahana kelebeği', 'Large White', 'Großer Kohlweißling', 'Piéride du chou', 'Blanca de la col', 'Borboleta-da-couve', 'Cavolaia maggiore'],
    Species.commonBlue: ['Çokgözlü mavi', 'Common Blue', 'Hauhechel-Bläuling', 'Azuré commun', 'Ícaro', 'Azul-comum', 'Icaro'],
    Species.scarceSwallowtail: ['Erik kırlangıçkuyruğu', 'Scarce Swallowtail', 'Segelfalter', 'Flambé', 'Chupaleches', 'Zebrada', 'Podalirio'],
    Species.cloudedYellow: ['Sarı azamet', 'Clouded Yellow', 'Wander-Gelbling', 'Souci', 'Colias común', 'Amarela', 'Croceo'],
    Species.orangeTip: ['Turuncu uçlu', 'Orange-tip', 'Aurorafalter', 'Aurore', 'Aurora', 'Aurora', 'Aurora'],
  };

  static const _habitatTr = {
    Species.monarch: 'Amerika kıtası',
    Species.blueMorpho: 'Orta ve Güney Amerika ormanları',
    Species.swallowtail: 'Avrupa, Asya ve Kuzey Amerika; Türkiye’de de görülür',
    Species.peacock: 'Avrupa ve Asya; Türkiye’de de görülür',
    Species.paintedLady: 'Neredeyse bütün dünya',
    Species.redAdmiral: 'Avrupa, Asya, Kuzey Afrika ve Kuzey Amerika',
    Species.brimstone: 'Avrupa, Asya ve Kuzey Afrika',
    Species.largeWhite: 'Avrupa, Asya ve Kuzey Afrika',
    Species.commonBlue: 'Avrupa, Asya ve Kuzey Afrika',
    Species.scarceSwallowtail: 'Avrupa ve Asya; Türkiye’de de görülür',
    Species.cloudedYellow: 'Avrupa, Kuzey Afrika ve Batı Asya',
    Species.orangeTip: 'Avrupa ve Asya',
  };

  static const _habitatEn = {
    Species.monarch: 'The Americas',
    Species.blueMorpho: 'Forests of Central and South America',
    Species.swallowtail: 'Europe, Asia and North America',
    Species.peacock: 'Europe and Asia',
    Species.paintedLady: 'Almost the whole world',
    Species.redAdmiral: 'Europe, Asia, North Africa and North America',
    Species.brimstone: 'Europe, Asia and North Africa',
    Species.largeWhite: 'Europe, Asia and North Africa',
    Species.commonBlue: 'Europe, Asia and North Africa',
    Species.scarceSwallowtail: 'Europe and Asia',
    Species.cloudedYellow: 'Europe, North Africa and Western Asia',
    Species.orangeTip: 'Europe and Asia',
  };

  static const _factTr = {
    Species.monarch: 'Kuzey Amerika’dan Meksika’ya binlerce kilometre göç eder.',
    Species.blueMorpho: 'Mavisi boyadan değil, ışığı kıran minicik pullardan gelir.',
    Species.swallowtail: 'Tırtılı tehlikede başının arkasından turuncu, kokulu bir çatal çıkarır.',
    Species.peacock: 'Kanatlarını sürterek tıslamaya benzer bir ses çıkarabilir.',
    Species.paintedLady: 'Afrika ile Avrupa arasında en uzun göç eden kelebeklerdendir.',
    Species.redAdmiral: 'Olgun, çürümeye yüz tutmuş meyvelerle beslenmeyi sever.',
    Species.brimstone: 'Kışı ergin olarak geçirir; ilkbaharda ilk görülen kelebeklerdendir.',
    Species.largeWhite: 'Tırtılları lahana ve brokoli yapraklarıyla beslenir.',
    Species.commonBlue: 'Tırtılları karıncalarla dost olur; karıncalar onları korur.',
    Species.scarceSwallowtail: 'Kuyruğundaki göz desenleri kuşları başının orada olduğuna inandırır.',
    Species.cloudedYellow: 'Her yıl güneyden kuzeye göç ederek yazın Avrupa’ya yayılır.',
    Species.orangeTip: 'Kanat ucu yalnızca erkeklerde turuncudur.',
  };

  static const _factEn = {
    Species.monarch: 'It migrates thousands of kilometres from North America to Mexico.',
    Species.blueMorpho: 'Its blue comes from tiny light-bending scales, not pigment.',
    Species.swallowtail: 'When threatened, its caterpillar pushes out an orange, smelly fork.',
    Species.peacock: 'It can make a hissing sound by rubbing its wings together.',
    Species.paintedLady: 'It is one of the longest-migrating butterflies, between Africa and Europe.',
    Species.redAdmiral: 'It loves feeding on ripe, fermenting fruit.',
    Species.brimstone: 'Adults survive the winter, so it is one of the first butterflies of spring.',
    Species.largeWhite: 'Its caterpillars feed on cabbage and broccoli leaves.',
    Species.commonBlue: 'Its caterpillars befriend ants, which protect them.',
    Species.scarceSwallowtail: 'Eyespots on its tails trick birds into attacking the wrong end.',
    Species.cloudedYellow: 'Each year it migrates north and spreads across Europe in summer.',
    Species.orangeTip: 'Only the males have orange wing tips.',
  };
}
