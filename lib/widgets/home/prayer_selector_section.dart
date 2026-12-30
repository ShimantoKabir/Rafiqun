import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';
import 'daily_prayer_tile.dart';

class PrayerSelectorSection extends StatelessWidget {
  const PrayerSelectorSection({
    super.key,
    required this.selectedPrayer,
    required this.customRakats,
    required this.completedToday,
    required this.strings,
    required this.onSelectPrayer,
    required this.onSetCustomRakats,
  });

  final PrayerSpec selectedPrayer;
  final int customRakats;
  final Set<PrayerPresetId> completedToday;
  final AppStrings strings;
  final ValueChanged<PrayerSpec> onSelectPrayer;
  final ValueChanged<int> onSetCustomRakats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                strings.choosePrayerTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: SalahPalette.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              strings.rakatSujudSummary(
                selectedPrayer.rakats,
                selectedPrayer.totalSujuds,
              ),
              style: const TextStyle(
                color: SalahPalette.emeraldBright,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: PrayerSpec.dailyFive.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.74,
          ),
          itemBuilder: (context, index) {
            final prayer = PrayerSpec.dailyFive[index];
            return DailyPrayerTile(
              prayer: prayer,
              displayName: strings.prayerName(
                prayer.id,
                fallback: prayer.name,
              ),
              isSelected: selectedPrayer.id == prayer.id,
              isDoneToday: completedToday.contains(prayer.id),
              onTap: () => onSelectPrayer(prayer),
            );
          },
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: PrayerSpec.extraPrayers.map((extra) {
            final isSelected = selectedPrayer.id == extra.id;
            final displayRakats = extra.id == PrayerPresetId.custom
                ? customRakats
                : extra.rakats;
            final pName = strings.prayerName(extra.id, fallback: extra.name);
            return ChoiceChip(
              label: Text('$pName • $displayRakats'),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) => onSelectPrayer(extra),
              selectedColor: const Color(0xFF065F46),
              backgroundColor: SalahPalette.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : SalahPalette.textSecondary,
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
              side: BorderSide(
                color: isSelected
                    ? SalahPalette.emeraldBright
                    : SalahPalette.borderSubtle,
              ),
            );
          }).toList(),
        ),
        if (selectedPrayer.id == PrayerPresetId.custom) ...[
          const SizedBox(height: 12),
          ModernGlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            borderRadius: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  strings.customRakatCountLabel,
                  style: const TextStyle(
                    color: SalahPalette.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: customRakats > 1
                          ? () => onSetCustomRakats(customRakats - 1)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline_rounded),
                      color: SalahPalette.emeraldBright,
                    ),
                    Text(
                      '$customRakats',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                    IconButton(
                      onPressed: customRakats < 20
                          ? () => onSetCustomRakats(customRakats + 1)
                          : null,
                      icon: const Icon(Icons.add_circle_outline_rounded),
                      color: SalahPalette.emeraldBright,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
