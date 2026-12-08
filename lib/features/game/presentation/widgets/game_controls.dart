import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/pebble.dart';

/// Geri al, Baştan ve İpucu taşları (tasarım: 96×68, ipucu bal rengi).
class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.onUndo,
    required this.onRestart,
    required this.onHint,
  });

  final VoidCallback? onUndo;
  final VoidCallback? onRestart;
  final VoidCallback? onHint;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _ToolStone(
            icon: Icons.undo_rounded,
            label: strings.undo,
            semanticLabel: strings.undoHint,
            onTap: onUndo,
          ),
          _ToolStone(
            icon: Icons.refresh_rounded,
            label: strings.restart,
            semanticLabel: strings.restartHint,
            variantB: true,
            onTap: onRestart,
          ),
          _ToolStone(
            icon: Icons.lightbulb_outline_rounded,
            label: strings.hint,
            semanticLabel: strings.hintHint,
            honey: true,
            onTap: onHint,
          ),
        ],
      ),
    );
  }
}

class _ToolStone extends StatelessWidget {
  const _ToolStone({
    required this.icon,
    required this.label,
    required this.semanticLabel,
    required this.onTap,
    this.variantB = false,
    this.honey = false,
  });

  final IconData icon;
  final String label;
  final String semanticLabel;
  final VoidCallback? onTap;
  final bool variantB;
  final bool honey;

  static const _ink = Color(0xFF2B1E12);

  @override
  Widget build(BuildContext context) {
    return Pebble(
      face: honey ? AppColors.honey500 : AppColors.stone300,
      edge: honey ? AppColors.honey700 : AppColors.stone500,
      width: 96,
      height: 68,
      variantB: variantB,
      semanticLabel: semanticLabel,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: _ink),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.nunito(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}
