import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../theme/app_theme.dart';
import '../prayer_mat_diagram.dart';

class PrayerMatPlacementCard extends StatelessWidget {
  const PrayerMatPlacementCard({
    super.key,
    required this.strings,
  });

  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.center_focus_weak_rounded,
                color: SalahPalette.tealGlow,
                size: 19,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  strings.matPlacementTitle,
                  style: const TextStyle(
                    color: SalahPalette.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          PrayerMatDiagram(compact: true, strings: strings),
        ],
      ),
    );
  }
}
