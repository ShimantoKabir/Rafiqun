import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class ActivePrayerBottomDock extends StatelessWidget {
  const ActivePrayerBottomDock({
    super.key,
    required this.session,
    required this.strings,
    required this.showSimButton,
    required this.onUndo,
    required this.onManualIncrement,
    required this.onSimulate,
    required this.onFinish,
    required this.onReset,
  });

  final PrayerSessionState session;
  final AppStrings strings;
  final bool showSimButton;
  final VoidCallback onUndo;
  final VoidCallback onManualIncrement;
  final VoidCallback onSimulate;
  final VoidCallback onFinish;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: ModernGlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        borderRadius: 20,
        child: Row(
          children: [
            OutlinedButton.icon(
              onPressed: session.completedSujuds > 0 ? onUndo : null,
              icon: const Icon(Icons.undo_rounded, size: 17),
              label: Text(strings.undoButton),
              style: OutlinedButton.styleFrom(
                foregroundColor: SalahPalette.textPrimary,
                side: const BorderSide(color: SalahPalette.borderHighlight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: !session.isComplete ? onManualIncrement : null,
              icon: const Icon(Icons.add_rounded, size: 17),
              label: Text(strings.plusOneSujudButton),
              style: OutlinedButton.styleFrom(
                foregroundColor: SalahPalette.tealGlow,
                side: const BorderSide(color: SalahPalette.borderHighlight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            if (showSimButton && !session.isComplete) ...[
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: onSimulate,
                style: OutlinedButton.styleFrom(
                  foregroundColor: SalahPalette.goldSoft,
                  side: const BorderSide(color: Color(0xFF78350F)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Sim'),
              ),
            ],
            const Spacer(),
            if (session.isComplete)
              FilledButton.icon(
                onPressed: onFinish,
                icon: const Icon(Icons.check_rounded, size: 18),
                label: Text(strings.finishButton),
                style: FilledButton.styleFrom(
                  backgroundColor: SalahPalette.emerald,
                  foregroundColor: const Color(0xFF022C22),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
            else
              IconButton(
                onPressed: session.completedSujuds > 0 ? onReset : null,
                icon: const Icon(Icons.refresh_rounded),
                color: SalahPalette.textSecondary,
                tooltip: strings.resetPrayerTooltip,
              ),
          ],
        ),
      ),
    );
  }
}
