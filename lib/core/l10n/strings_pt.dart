import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Português (Brasil)
final class PtStrings extends AppStrings {
  const PtStrings();

  @override
  String get languageName => 'Português (Brasil)';

  @override
  String get homeTagline => 'Descanse a mente. Cada folha, uma só vez.';
  @override
  String get play => 'Jogar';
  @override
  String get playAgain => 'Jogar de novo';
  @override
  String level(int id) => 'Fase $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Fácil',
        DifficultyTier.medium => 'Médio',
        DifficultyTier.hard => 'Difícil',
      };
  @override
  String get butterflyGarden => 'Jardim de borboletas';
  @override
  String get removeAdsShort => 'Sem\nanúncios';
  @override
  String get removeAds => 'Remover anúncios';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'cercas',
        LevelRule.tunnel => 'túneis de tronco',
        LevelRule.slip => 'folhas escorregadias',
        LevelRule.curl => 'folhas enroladas',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Nova regra na fase $levelId: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Nova regra nesta fase: ${ruleName(rule)}';
  @override
  String get heroImage => 'Uma lagarta sorridente sobre uma folha grande, uma amora à frente e uma borboleta acima';
  @override
  String leavesEatenLabel(int count) => 'Folhas comidas: $count';
  @override
  String get loadFailed => 'Não foi possível carregar as fases';
  @override
  String levelNotFound(int id) => 'Fase $id não encontrada';
  @override
  String get home => 'Início';
  @override
  String get backToHome => 'Voltar ao início';
  @override
  String get settings => 'Configurações';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Coma as amoras em ordem e passe uma vez por cada folha.',
        if (rules.contains(LevelRule.walls)) 'As cercas bloqueiam a passagem.',
        if (rules.contains(LevelRule.tunnel)) 'Quem entra num tronco sai pela outra ponta da mesma cor.',
        if (rules.contains(LevelRule.slip)) 'Não se vira numa folha escorregadia.',
        if (rules.contains(LevelRule.curl)) 'Não se atravessa uma folha enrolada em linha reta.',
      ].join(' ');
  @override
  String get moveUndone => 'Jogada desfeita, nenhuma vida perdida.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'Não dá para sair do campo',
        RejectReason.notAdjacent => 'A lagarta só passa para a folha ao lado',
        RejectReason.alreadyEaten => 'Esta folha já foi comida',
        RejectReason.blockedByFence => 'A cerca bloqueia a passagem!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'As amoras são comidas em ordem' : 'Primeiro a amora $nextNumber!',
        RejectReason.finishTooEarly => 'A última amora fica para o final',
        RejectReason.mustGoStraight => 'Folha escorregadia: siga reto, sem virar!',
        RejectReason.mustTurn => 'Folha enrolada: aqui você tem que virar!',
      };
  @override
  String get hintNotice => 'Dica: as próximas 3 folhas estão brilhando';
  @override
  String leavesEaten(int eaten, int total) => 'Folhas comidas $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Borboleta em 1 fase' : 'Borboleta em $count fases';
  @override
  String get undo => 'Desfazer';
  @override
  String get restart => 'Recomeçar';
  @override
  String get hint => 'Dica';
  @override
  String get undoHint => 'Desfazer o último passo';
  @override
  String get restartHint => 'Recomeçar a fase';
  @override
  String get hintHint => 'Mostrar as próximas três folhas';

  @override
  String levelComplete(int id) => 'Fase $id concluída';
  @override
  String get fieldCleared => 'Campo limpo';
  @override
  String get plusButterfly => '+1 borboleta';
  @override
  String garden(int count, int slots) => 'Jardim $count/$slots';
  @override
  String get continueLabel => 'Continuar';
  @override
  String get allLevelsDone => 'Todas as fases concluídas';
  @override
  String get goToGarden => 'Ir ao jardim';
  @override
  String get cocoonImage => 'O campo foi todo comido; uma borboleta sai voando do casulo no canto';

  @override
  String get sound => 'Som';
  @override
  String get vibration => 'Vibração';
  @override
  String get language => 'Idioma';
  @override
  String get phoneLanguage => 'Idioma do celular';
  @override
  String get restorePurchases => 'Restaurar compras';
  @override
  String get privacySettings => 'Configurações de privacidade';
  @override
  String get privacyPolicy => 'Política de privacidade';
  @override
  String version(String v) => 'Versão $v';
  @override
  String get pricePlaceholder => '[PREÇO]';

  @override
  String get tutorialLabel => 'Tutorial';
  @override
  String get tutorialDrag => 'Arraste o dedo e deixe a lagarta comer!';
  @override
  String get tutorialRulesTitle => 'Duas regras';
  @override
  String get tutorialRule1 => '1. Coma as amoras na ordem: 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Passe uma única vez por cada folha; com o campo limpo, você entra no casulo.';
  @override
  String tutorialProgress(int count) => 'Tutorial · $count fases';
  @override
  String get newRuleLabel => 'Nova regra';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Cercas',
        LevelRule.tunnel || LevelRule.numbers => 'Túneis de tronco',
        LevelRule.slip => 'Folhas escorregadias',
        LevelRule.curl => 'Folhas enroladas',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Não dá para atravessar uma cerca; contorne-a.',
        LevelRule.tunnel || LevelRule.numbers => 'Entre por uma ponta de um tronco oco e você sai pela outra ponta da mesma cor.',
        LevelRule.slip => 'Numa folha com gotas não dá para virar: atravesse em linha reta e saia pelo lado oposto.',
        LevelRule.curl => 'Uma folha com seta enrolada não se atravessa em linha reta; vire à esquerda ou à direita.',
      };
  @override
  String get gotIt => 'Entendi';

  @override
  String gardenNumber(int number) => 'Jardim $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots borboletas';
  @override
  String get gardenRule => 'A cada 3 fases chega uma borboleta.';
  @override
  String get keepPlaying => 'Continuar jogando';
  @override
  String butterflyName(int index) => const ['Céu', 'Rosa', 'Limão', 'Lavanda', 'Coral', 'Hortelã', 'Noite', 'Folha', 'Areia', 'Ameixa', 'Ferrugem', 'Neve'][index % 12];
  @override
  String butterflySemantic(String name) => 'Borboleta $name';
  @override
  String lockedSlot(int levelId) => 'Chega com a fase $levelId';

  @override
  String get purchasesInStoreVersion => 'A versão de teste não tem anúncios; as compras chegam na versão da loja';
  @override
  String get consentInStoreVersion => 'As permissões de anúncios chegam na versão da loja';
  @override
  String get privacyPolicySoon => 'A página da política de privacidade está sendo preparada';

  @override
  String get leavesUnit => 'folhas';
  @override
  String get loading => 'Preparando as folhas…';
  @override
  String get subtitle => 'Quebra-cabeça da lagarta';
  @override
  String plusLeaves(int count) => '+$count folhas';
  @override
  String newSpecies(String name) => 'Nova espécie: $name';
  @override
  String currentLanguage(String name) => 'Agora: $name';
  @override
  String get close => 'Fechar';
  @override
  String get removeAdsTagline => 'Sem interrupções entre as fases — só você e o campo.';
  @override
  List<String> get adBenefits => ['Sem anúncios entre as fases', 'Pagamento único, sem assinatura', 'Restaurável na mesma conta da loja'];
  @override
  String buyFor(String price) => 'Comprar · $price';
  @override
  String get storeNote => 'O pagamento é cobrado na sua conta da App Store ou do Google Play.';
  @override
  String get wingspan => 'Envergadura';
  @override
  String get habitat => 'Onde vive';
  @override
  String get funFact => 'Curiosidade';
  @override
  String get collection => 'Coleção';
  @override
  String earnedAt(int levelId) => 'Ganha na fase $levelId';
  @override
  String get newBadge => 'Nova';
  @override
  String get nextSlot => 'Próxima';
  @override
  String get butterflyLevel => 'Uma borboleta espera no fim desta fase';
  @override
  String regionName(int index) => const ['O Prado', 'Trilha das Amoras', 'Jardim Cercado', 'Planície das Borboletas', 'Bosque dos Troncos', 'Pedras de Musgo', 'Trilha Sombreada', 'Prado das Abelhas', 'Encosta de Orvalho', 'Mata dos Sussurros', 'Colina das Pinhas', 'Jardim da Lua', 'Caminho da Hera', 'Riacho Seco', 'Campo de Margaridas', 'Anel de Cogumelos', 'Cumeeira do Vento', 'Bosque de Âmbar', 'Última Flor', 'Reino das Borboletas'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'REGIÃO $index';
  @override
  String regionUnlocked(int index) => 'REGIÃO $index ABERTA';
  @override
  String regionLockedHint(int levelId) => 'Abre ao concluir a fase $levelId';
  @override
  String get regionEnter => 'Começar';
  @override
  String get regionLocked => 'Região bloqueada';
}
