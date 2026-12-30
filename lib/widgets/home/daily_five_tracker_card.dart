import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class DailyFiveTrackerCard extends StatelessWidget {
  const DailyFiveTrackerCard({
    super.key,
    required this.completedToday,
    required this.strings,
  });

  final Set<PrayerPresetId> completedToday;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final fardDoneCount = PrayerSpec.dailyFive
        .where((p) => completedToday.contains(p.id))
        .length;

    return ModernGlassCard(
      gradientColors: const [
        Color(0xFF102C23),
        Color(0xFF091914),
      ],
      borderColor: SalahPalette.borderHighlight,
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: CircularProgressIndicator(
                      value: fardDoneCount / 5.0,
                      strokeWidth: 5.5,
                      strokeCap: StrokeCap.round,
                      backgroundColor: const Color(0xFF14352B),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        SalahPalette.emeraldBright,
                      ),
                    ),
                  ),
                  Text(
                    '$fardDoneCount/5',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.dailyTrackerTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      strings.dailyTrackerSubtitle,
                      style: const TextStyle(
                        color: SalahPalette.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: PrayerSpec.dailyFive.map((p) {
              final done = completedToday.contains(p.id);
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: done
                          ? SalahPalette.emerald.withValues(alpha: 0.18)
                          : const Color(0xFF081511),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: done
                            ? SalahPalette.emeraldBright
                            : SalahPalette.borderSubtle,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          done
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 13,
                          color: done
                              ? SalahPalette.emeraldBright
                              : SalahPalette.textMuted,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          strings.prayerName(p.id, fallback: p.name),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: done
                                ? SalahPalette.textPrimary
                                : SalahPalette.textMuted,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
