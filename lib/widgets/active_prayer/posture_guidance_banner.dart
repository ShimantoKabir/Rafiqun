import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class PostureGuidanceBanner extends StatelessWidget {
  const PostureGuidanceBanner({
    super.key,
    required this.session,
    required this.strings,
    required this.accentColor,
  });

  final PrayerSessionState session;
  final AppStrings strings;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isTashahhud =
        session.isSittingFirstTashahhud || session.isComplete;

    return ModernGlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: 20,
      gradientColors: isTashahhud
          ? [
              accentColor.withValues(alpha: 0.22),
              accentColor.withValues(alpha: 0.08),
            ]
          : const [SalahPalette.surfaceElevated, SalahPalette.surface],
      borderColor: isTashahhud ? accentColor : SalahPalette.borderSubtle,
      glowColor: isTashahhud ? accentColor : null,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              session.isComplete
                  ? Icons.verified_rounded
                  : session.isSittingFirstTashahhud
                      ? Icons.airline_seat_recline_normal_rounded
                      : Icons.mosque_rounded,
              color: accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.postureTitle(session),
                  style: TextStyle(
                    color: isTashahhud ? accentColor : Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  strings.postureSubtitle(session),
                  style: const TextStyle(
                    color: SalahPalette.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
