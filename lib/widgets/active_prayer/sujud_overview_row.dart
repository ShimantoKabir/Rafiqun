import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class SujudOverviewRow extends StatelessWidget {
  const SujudOverviewRow({
    super.key,
    required this.session,
    required this.strings,
    required this.sujudInRakatRatio,
    required this.totalSujudRatio,
    required this.counterFontSize,
    required this.lowGlare,
    required this.compactScreen,
  });

  final PrayerSessionState session;
  final AppStrings strings;
  final double sujudInRakatRatio;
  final double totalSujudRatio;
  final double counterFontSize;
  final bool lowGlare;
  final bool compactScreen;

  @override
  Widget build(BuildContext context) {
    return Row(
      key: const Key('top_sujud_cards_row'),
      children: [
        Expanded(
          child: ModernGlassCard(
            padding: EdgeInsets.symmetric(
              horizontal: 14,
              vertical: compactScreen ? 9 : 11,
            ),
            borderRadius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.sujudInRakatHeader,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SalahPalette.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${session.sujudsRemainingInCurrentRakat}',
                          key: const Key('sujud_in_rakat_remaining_value'),
                          style: TextStyle(
                            color: lowGlare
                                ? const Color(0xFFE6FAF2)
                                : Colors.white,
                            fontSize: counterFontSize,
                            height: 0.98,
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [
                              FontFeature.tabularFigures(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SujudCapsule(
                          label: 'S1',
                          completed: session.sujudsDoneInCurrentRakat >= 1,
                        ),
                        const SizedBox(height: 5),
                        SujudCapsule(
                          label: 'S2',
                          completed: session.sujudsDoneInCurrentRakat >= 2,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    key: const Key('sujud_in_rakat_progress_bar'),
                    value: sujudInRakatRatio,
                    minHeight: 6.5,
                    backgroundColor: const Color(0xFF2D210E),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFF59E0B),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ModernGlassCard(
            padding: EdgeInsets.symmetric(
              horizontal: 14,
              vertical: compactScreen ? 9 : 11,
            ),
            borderRadius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  strings.totalSujudHeader,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SalahPalette.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${session.totalSujudsRemaining}',
                    key: const Key('total_sujud_remaining_value'),
                    style: TextStyle(
                      color: const Color(0xFF38BDF8),
                      fontSize: counterFontSize,
                      height: 0.98,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    key: const Key('total_sujud_progress_bar'),
                    value: totalSujudRatio,
                    minHeight: 6.5,
                    backgroundColor: const Color(0xFF10283C),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF38BDF8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SujudCapsule extends StatelessWidget {
  const SujudCapsule({
    super.key,
    required this.label,
    required this.completed,
  });

  final String label;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: completed
            ? SalahPalette.emerald.withValues(alpha: 0.22)
            : const Color(0xFF0A1B15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: completed
              ? SalahPalette.emeraldBright
              : SalahPalette.borderHighlight,
          width: 1.4,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            completed ? Icons.check_rounded : Icons.south_rounded,
            size: 13,
            color: completed
                ? SalahPalette.emeraldBright
                : SalahPalette.textMuted,
          ),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              color: completed
                  ? SalahPalette.emeraldBright
                  : SalahPalette.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
