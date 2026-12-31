import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../services/salah_sensor_bridge.dart';
import '../../theme/app_theme.dart';
import 'settings_toggle_tile.dart';

class SensorEngineSettingsCard extends StatelessWidget {
  const SensorEngineSettingsCard({
    super.key,
    required this.config,
    required this.capabilities,
    required this.strings,
    required this.onConfigChanged,
    required this.onRequestCameraPermission,
    this.highlighted = false,
    this.sensitivitySectionKey,
  });

  final SensorConfig config;
  final SensorCapabilities capabilities;
  final AppStrings strings;
  final ValueChanged<SensorConfig> onConfigChanged;
  final VoidCallback onRequestCameraPermission;
  final bool highlighted;
  final Key? sensitivitySectionKey;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      borderColor:
          highlighted ? SalahPalette.emeraldBright : SalahPalette.borderSubtle,
      glowColor: highlighted ? SalahPalette.emerald : null,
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
                  Icons.sensors_rounded,
                  color: SalahPalette.emeraldBright,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.sensorEngineTitle,
                      style: const TextStyle(
                        color: SalahPalette.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      strings.sensorEngineSubtitle,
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
          const SizedBox(height: 12),
          SettingsToggleTile(
            icon: Icons.radar_rounded,
            title: strings.proximityTitle,
            subtitle: strings.proximitySubtitle(
              isNative: capabilities.isNativeSupported,
              hasProximity: capabilities.hasProximity,
              maxRange: capabilities.proximityMaxRange,
            ),
            value: config.useProximity,
            onChanged: (v) =>
                onConfigChanged(config.copyWith(useProximity: v)),
          ),
          SettingsToggleTile(
            icon: Icons.wb_incandescent_outlined,
            title: strings.ambientLightTitle,
            subtitle: strings.ambientLightSubtitle(
              isNative: capabilities.isNativeSupported,
              hasLight: capabilities.hasLight,
            ),
            value: config.useLight,
            onChanged: (v) => onConfigChanged(config.copyWith(useLight: v)),
          ),
          SettingsToggleTile(
            icon: Icons.camera_front_rounded,
            title: strings.frontCameraTitle,
            subtitle: strings.frontCameraSubtitle(
              needsPermission: capabilities.isNativeSupported &&
                  capabilities.hasFrontCamera &&
                  !capabilities.cameraPermissionGranted,
            ),
            value: config.useCamera,
            onChanged: (v) => onConfigChanged(config.copyWith(useCamera: v)),
          ),
          if (capabilities.isNativeSupported &&
              capabilities.hasFrontCamera &&
              !capabilities.cameraPermissionGranted &&
              config.useCamera)
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 4),
              child: OutlinedButton.icon(
                onPressed: onRequestCameraPermission,
                icon: const Icon(Icons.verified_user_outlined, size: 17),
                label: Text(strings.allowCameraAccess),
                style: OutlinedButton.styleFrom(
                  foregroundColor: SalahPalette.goldSoft,
                  side: const BorderSide(color: SalahPalette.gold),
                ),
              ),
            ),
          const Divider(color: SalahPalette.borderSubtle, height: 22),
          Column(
            key: sensitivitySectionKey,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.sensitivityProfileTitle,
                style: const TextStyle(
                  color: SalahPalette.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<SensorSensitivity>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: SensorSensitivity.conservative,
                      label: Text(
                        strings.sensitivityStrict,
                        maxLines: 1,
                        softWrap: false,
                      ),
                    ),
                    ButtonSegment(
                      value: SensorSensitivity.balanced,
                      label: Text(
                        strings.sensitivityBalanced,
                        maxLines: 1,
                        softWrap: false,
                      ),
                    ),
                    ButtonSegment(
                      value: SensorSensitivity.sensitive,
                      label: Text(
                        strings.sensitivityHigh,
                        maxLines: 1,
                        softWrap: false,
                      ),
                    ),
                  ],
                  selected: {config.sensitivity},
                  onSelectionChanged: (selection) => onConfigChanged(
                    config.copyWith(sensitivity: selection.first),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
