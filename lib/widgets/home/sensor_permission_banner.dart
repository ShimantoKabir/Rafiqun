import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';
import '../../view_models/settings_view_model.dart';

class SensorPermissionBanner extends StatelessWidget {
  const SensorPermissionBanner({
    super.key,
    required this.settingsViewModel,
    required this.onGoToSettings,
  });

  final SettingsViewModel settingsViewModel;
  final VoidCallback onGoToSettings;

  @override
  Widget build(BuildContext context) {
    if (!settingsViewModel.showHomeSensorSetupBanner) {
      return const SizedBox.shrink();
    }

    final s = settingsViewModel.strings;
    final needsProx = settingsViewModel.needsProximityPermission;
    final needsLight = settingsViewModel.needsLightPermission;
    final needsCamera = settingsViewModel.needsCameraPermission;
    final needsHighSens = settingsViewModel.needsHighSensitivity;

    final pendingItems = <({Key key, IconData icon, String label})>[
      if (needsProx)
        (
          key: const Key('banner_missing_proximity'),
          icon: Icons.radar_rounded,
          label: s.missingProximityLabel,
        ),
      if (needsLight)
        (
          key: const Key('banner_missing_light'),
          icon: Icons.wb_incandescent_outlined,
          label: s.missingLightLabel,
        ),
      if (needsCamera)
        (
          key: const Key('banner_missing_camera'),
          icon: Icons.camera_front_rounded,
          label: s.missingCameraLabel(
            onlyOsPermissionNeeded: settingsViewModel.needsCameraOsPermission &&
                !settingsViewModel.needsCameraToggle,
          ),
        ),
      if (needsHighSens)
        (
          key: const Key('banner_missing_high_sensitivity'),
          icon: Icons.tune_rounded,
          label: s.missingHighSensitivityLabel,
        ),
    ];

    return ModernGlassCard(
      key: const Key('home_sensor_permission_banner'),
      padding: const EdgeInsets.all(14),
      borderRadius: 20,
      gradientColors: const [
        Color(0xFF3A1D06),
        Color(0xFF211004),
      ],
      borderColor: const Color(0xFFF59E0B),
      glowColor: const Color(0xFFD97706),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: const Color(0xFFFBBF24).withValues(alpha: 0.45),
                  ),
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFFBBF24),
                  size: 20,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.sensorBannerTitle(
                        needsAnySensor:
                            settingsViewModel.needsAnySensorPermission,
                        needsHighSensitivity: needsHighSens,
                      ),
                      style: const TextStyle(
                        color: Color(0xFFFEF3C7),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      s.sensorBannerSubtitle,
                      style: const TextStyle(
                        color: Color(0xFFFDE68A),
                        fontSize: 11.5,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: pendingItems.map((item) {
              return Container(
                key: item.key,
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF291404),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.65),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      size: 13.5,
                      color: const Color(0xFFFBBF24),
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        item.label,
                        style: const TextStyle(
                          color: Color(0xFFFEF3C7),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              key: const Key('sensor_banner_go_to_settings_cta'),
              onPressed: onGoToSettings,
              icon: const Icon(Icons.tune_rounded, size: 17),
              label: Text(
                s.sensorBannerCtaLabel,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF59E0B),
                foregroundColor: const Color(0xFF1C0F02),
                minimumSize: const Size.fromHeight(40),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
