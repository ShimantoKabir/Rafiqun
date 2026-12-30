import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class RulingVerdictCard extends StatelessWidget {
  const RulingVerdictCard({
    super.key,
    required this.badgeText,
    required this.summaryText,
  });

  final String badgeText;
  final String summaryText;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      gradientColors: const [
        Color(0xFF0E2F24),
        Color(0xFF081A14),
      ],
      borderColor: SalahPalette.emeraldBright.withValues(alpha: 0.65),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: SalahPalette.emerald.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: SalahPalette.emeraldBright.withValues(alpha: 0.55),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.verified_rounded,
                  color: SalahPalette.emeraldBright,
                  size: 15,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    badgeText,
                    style: const TextStyle(
                      color: SalahPalette.emeraldBright,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            summaryText,
            style: const TextStyle(
              color: SalahPalette.textPrimary,
              fontSize: 13.5,
              height: 1.48,
            ),
          ),
        ],
      ),
    );
  }
}
