import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';
import 'settings_toggle_tile.dart';

class ControlsDisplaySettingsCard extends StatelessWidget {
  const ControlsDisplaySettingsCard({
    super.key,
    required this.config,
    required this.strings,
    required this.onConfigChanged,
  });

  final SensorConfig config;
  final AppStrings strings;
  final ValueChanged<SensorConfig> onConfigChanged;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: SalahPalette.emerald.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  color: SalahPalette.tealGlow,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  strings.controlsDisplayTitle,
                  style: const TextStyle(
                    color: SalahPalette.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SettingsToggleTile(
            icon: Icons.touch_app_rounded,
            title: strings.touchFallbackTitle,
            subtitle: strings.touchFallbackSubtitle,
            value: config.tapFallbackEnabled,
            onChanged: (v) =>
                onConfigChanged(config.copyWith(tapFallbackEnabled: v)),
          ),
          SettingsToggleTile(
            icon: Icons.vibration_rounded,
            title: strings.hapticsTitle,
            subtitle: strings.hapticsSubtitle,
            value: config.hapticsEnabled,
            onChanged: (v) =>
                onConfigChanged(config.copyWith(hapticsEnabled: v)),
          ),
          SettingsToggleTile(
            icon: Icons.nightlight_round,
            title: strings.wakeLockTitle,
            subtitle: strings.wakeLockSubtitle,
            value: config.keepScreenAwake,
            onChanged: (v) => onConfigChanged(
              config.copyWith(
                keepScreenAwake: v,
                lowGlareMode: v,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
