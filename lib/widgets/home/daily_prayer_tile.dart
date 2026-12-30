import 'package:material_ui/material_ui.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class DailyPrayerTile extends StatelessWidget {
  const DailyPrayerTile({
    super.key,
    required this.prayer,
    required this.displayName,
    required this.isSelected,
    required this.isDoneToday,
    required this.onTap,
  });

  final PrayerSpec prayer;
  final String displayName;
  final bool isSelected;
  final bool isDoneToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isSelected ? 1.03 : 1.0,
      duration: const Duration(milliseconds: 180),
      child: ModernGlassCard(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        borderRadius: 18,
        gradientColors: isSelected
            ? const [Color(0xFF0B5D46), Color(0xFF063B2C)]
            : const [SalahPalette.surfaceElevated, SalahPalette.surface],
        borderColor: isSelected
            ? SalahPalette.emeraldBright
            : SalahPalette.borderSubtle,
        glowColor: isSelected ? SalahPalette.emerald : null,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (isDoneToday)
              const Icon(
                Icons.check_circle_rounded,
                color: SalahPalette.emeraldBright,
                size: 13,
              )
            else
              Text(
                prayer.arabicName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected
                      ? SalahPalette.goldSoft
                      : SalahPalette.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            Text(
              '${prayer.rakats}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                height: 1.05,
                fontWeight: FontWeight.w800,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFFD1FAE5)
                    : SalahPalette.textSecondary,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
