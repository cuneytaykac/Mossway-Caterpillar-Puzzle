import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Español
final class EsStrings extends AppStrings {
  const EsStrings();

  @override
  String get languageName => 'Español';

  @override
  String get homeTagline => 'Relaja la mente. Cada hoja, una sola vez.';
  @override
  String get play => 'Jugar';
  @override
  String get playAgain => 'Jugar de nuevo';
  @override
  String level(int id) => 'Nivel $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Fácil',
        DifficultyTier.medium => 'Medio',
        DifficultyTier.hard => 'Difícil',
      };
  @override
  String get butterflyGarden => 'Jardín de mariposas';
  @override
  String get removeAdsShort => 'Sin\nanuncios';
  @override
  String get removeAds => 'Quitar anuncios';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'vallas',
        LevelRule.tunnel => 'túneles de tronco',
        LevelRule.slip => 'hojas resbaladizas',
        LevelRule.curl => 'hojas rizadas',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Nueva regla en el nivel $levelId: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Nueva regla en este nivel: ${ruleName(rule)}';
  @override
  String get heroImage => 'Una oruga sonriente sobre una hoja grande, una baya delante y una mariposa arriba';
  @override
  String leavesEatenLabel(int count) => 'Hojas comidas: $count';
  @override
  String get loadFailed => 'No se pudieron cargar los niveles';
  @override
  String levelNotFound(int id) => 'Nivel $id no encontrado';
  @override
  String get home => 'Inicio';
  @override
  String get backToHome => 'Volver al inicio';
  @override
  String get settings => 'Ajustes';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Come las bayas en orden y pasa una vez por cada hoja.',
        if (rules.contains(LevelRule.walls)) 'Las vallas cortan el paso.',
        if (rules.contains(LevelRule.tunnel)) 'Quien entra en un tronco sale por el otro extremo del mismo color.',
        if (rules.contains(LevelRule.slip)) 'En una hoja resbaladiza no se gira.',
        if (rules.contains(LevelRule.curl)) 'Una hoja rizada no se cruza en línea recta.',
      ].join(' ');
  @override
  String get moveUndone => 'Movimiento deshecho, sin perder vidas.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'No se puede salir del campo',
        RejectReason.notAdjacent => 'La oruga solo pasa a la hoja de al lado',
        RejectReason.alreadyEaten => 'Esta hoja ya está comida',
        RejectReason.blockedByFence => '¡La valla corta el paso!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Las bayas se comen en orden' : '¡Primero la baya $nextNumber!',
        RejectReason.finishTooEarly => 'La última baya va al final',
        RejectReason.mustGoStraight => '¡Hoja resbaladiza: sigue recto, sin girar!',
        RejectReason.mustTurn => '¡Hoja rizada: aquí tienes que girar!',
      };
  @override
  String get hintNotice => 'Pista: las 3 hojas siguientes brillan';
  @override
  String leavesEaten(int eaten, int total) => 'Hojas comidas $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Mariposa en 1 nivel' : 'Mariposa en $count niveles';
  @override
  String get undo => 'Deshacer';
  @override
  String get restart => 'Reiniciar';
  @override
  String get hint => 'Pista';
  @override
  String get undoHint => 'Deshacer el último paso';
  @override
  String get restartHint => 'Reiniciar el nivel';
  @override
  String get hintHint => 'Mostrar las tres hojas siguientes';

  @override
  String levelComplete(int id) => 'Nivel $id completado';
  @override
  String get fieldCleared => 'Campo limpio';
  @override
  String get plusButterfly => '+1 mariposa';
  @override
  String garden(int count, int slots) => 'Jardín $count/$slots';
  @override
  String get continueLabel => 'Continuar';
  @override
  String get allLevelsDone => 'Todos los niveles completados';
  @override
  String get goToGarden => 'Ir al jardín';
  @override
  String get cocoonImage => 'El campo está comido; una mariposa sale volando del capullo de la esquina';

  @override
  String get sound => 'Sonido';
  @override
  String get vibration => 'Vibración';
  @override
  String get language => 'Idioma';
  @override
  String get phoneLanguage => 'Idioma del teléfono';
  @override
  String get restorePurchases => 'Restaurar compras';
  @override
  String get privacySettings => 'Ajustes de privacidad';
  @override
  String get privacyPolicy => 'Política de privacidad';
  @override
  String version(String v) => 'Versión $v';
  @override
  String get pricePlaceholder => '[PRECIO]';

  @override
  String get tutorialLabel => 'Tutorial';
  @override
  String get tutorialDrag => '¡Desliza el dedo y la oruga come!';
  @override
  String get tutorialRulesTitle => 'Dos reglas';
  @override
  String get tutorialRule1 => '1. Come las bayas en orden: 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Pasa una sola vez por cada hoja; al terminar el campo, entras en el capullo.';
  @override
  String tutorialProgress(int count) => 'Tutorial · $count niveles';
  @override
  String get newRuleLabel => 'Nueva regla';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Vallas',
        LevelRule.tunnel || LevelRule.numbers => 'Túneles de tronco',
        LevelRule.slip => 'Hojas resbaladizas',
        LevelRule.curl => 'Hojas rizadas',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'No se puede cruzar una valla; rodéala.',
        LevelRule.tunnel || LevelRule.numbers => 'Entra por un extremo de un tronco hueco y saldrás por el otro extremo del mismo color.',
        LevelRule.slip => 'En una hoja con gotas no puedes girar: crúzala en línea recta y sal por el lado opuesto.',
        LevelRule.curl => 'Una hoja con flecha rizada no se cruza en línea recta; tienes que girar a la izquierda o a la derecha.',
      };
  @override
  String get gotIt => 'Entendido';

  @override
  String gardenNumber(int number) => 'Jardín $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots mariposas';
  @override
  String get gardenRule => 'Cada 3 niveles llega una mariposa.';
  @override
  String get keepPlaying => 'Seguir jugando';
  @override
  String butterflyName(int index) => const ['Cielo', 'Rosa', 'Limón', 'Lavanda', 'Coral', 'Menta', 'Noche', 'Hoja', 'Arena', 'Ciruela', 'Óxido', 'Nieve'][index % 12];
  @override
  String butterflySemantic(String name) => 'Mariposa $name';
  @override
  String lockedSlot(int levelId) => 'Llega con el nivel $levelId';

  @override
  String get purchasesInStoreVersion => 'La versión de prueba no tiene anuncios; las compras llegan con la versión de tienda';
  @override
  String get consentInStoreVersion => 'Los ajustes de consentimiento de anuncios llegan con la versión de tienda';
  @override
  String get privacyPolicySoon => 'La página de política de privacidad está en preparación';

  @override
  String get leavesUnit => 'hojas';
  @override
  String get loading => 'Preparando las hojas…';
  @override
  String get subtitle => 'Puzle de la oruga';
  @override
  String plusLeaves(int count) => '+$count hojas';
  @override
  String newSpecies(String name) => 'Nueva especie: $name';
  @override
  String currentLanguage(String name) => 'Ahora: $name';
  @override
  String get close => 'Cerrar';
  @override
  String get removeAdsTagline => 'Sin interrupciones entre niveles: solo tú y el campo.';
  @override
  List<String> get adBenefits => ['Sin anuncios entre niveles', 'Pago único, sin suscripción', 'Se restaura con la misma cuenta de la tienda'];
  @override
  String buyFor(String price) => 'Comprar · $price';
  @override
  String get storeNote => 'El pago se cobra en tu cuenta de App Store o Google Play.';
  @override
  String get wingspan => 'Envergadura';
  @override
  String get habitat => 'Dónde vive';
  @override
  String get funFact => 'Dato curioso';
  @override
  String get collection => 'Colección';
  @override
  String earnedAt(int levelId) => 'Ganada en el nivel $levelId';
  @override
  String get newBadge => 'Nueva';
  @override
  String get nextSlot => 'Siguiente';
  @override
  String get butterflyLevel => 'Al final de este nivel te espera una mariposa';
  @override
  String regionName(int index) => const ['La Pradera', 'Senda de Zarzas', 'Jardín Vallado', 'Llano de Mariposas', 'Bosque de Troncos', 'Piedras Musgosas', 'Senda Umbría', 'Prado de Abejas', 'Ladera de Rocío', 'Bosque Susurrante', 'Colina de Piñas', 'Jardín de Luna', 'Senda de Hiedra', 'Arroyo Seco', 'Campo de Margaritas', 'Círculo de Hongos', 'Cresta del Viento', 'Bosque de Ámbar', 'Última Flor', 'Reino de Mariposas'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'REGIÓN $index';
  @override
  String regionUnlocked(int index) => 'REGIÓN $index ABIERTA';
  @override
  String regionLockedHint(int levelId) => 'Se abre al terminar el nivel $levelId';
  @override
  String get regionEnter => 'Empezar';
  @override
  String get regionLocked => 'Región bloqueada';
}
