import 'package:material_ui/material_ui.dart';

import '../../models/prayer_models.dart';
import '../../models/prayer_recitation_models.dart';
import '../../theme/app_theme.dart';

class PrayerRecitationCard extends StatelessWidget {
  const PrayerRecitationCard({
    super.key,
    required this.item,
    required this.index,
    required this.language,
  });

  final PrayerRecitationItem item;
  final int index;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final isBn = language == AppLanguage.bangla;
    final isSurah = item.kind == RecitationKind.surah;
    final badgeColor = isSurah ? SalahPalette.goldSoft : SalahPalette.tealGlow;

    return ModernGlassCard(
      key: Key('recitation_card_${item.id}'),
      padding: const EdgeInsets.all(15),
      borderRadius: 20,
      borderColor: isSurah
          ? SalahPalette.gold.withValues(alpha: 0.42)
          : SalahPalette.borderHighlight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 27,
                height: 27,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: badgeColor.withValues(alpha: 0.55),
                  ),
                ),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isBn ? item.titleBn : '${item.titleEn} • ${item.titleBn}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isBn ? item.whenRecitedBn : item.whenRecitedEn,
                      style: TextStyle(
                        color: badgeColor,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
            decoration: BoxDecoration(
              color: const Color(0xFF071510),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SalahPalette.borderSubtle),
            ),
            child: Text(
              item.arabic,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                height: 1.62,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            isBn ? 'উচ্চারণ:' : 'উচ্চারণ / Pronunciation:',
            style: const TextStyle(
              color: SalahPalette.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            isBn
                ? item.pronunciationBn
                : '${item.pronunciationBn}\n(${item.transliterationEn})',
            style: const TextStyle(
              color: SalahPalette.emeraldBright,
              fontSize: 13,
              height: 1.45,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: SalahPalette.emerald.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: SalahPalette.emeraldBright.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'বাংলা অর্থ',
                  style: TextStyle(
                    color: SalahPalette.goldSoft,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.banglaMeaning,
                  style: const TextStyle(
                    color: SalahPalette.textPrimary,
                    fontSize: 13,
                    height: 1.48,
                  ),
                ),
                if (!isBn) ...[
                  const SizedBox(height: 6),
                  Text(
                    item.englishMeaning,
                    style: const TextStyle(
                      color: SalahPalette.textSecondary,
                      fontSize: 12,
                      height: 1.42,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
