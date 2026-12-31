import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../services/salah_sensor_bridge.dart';
import '../../services/sensor_fusion_detector.dart';
import '../../theme/app_theme.dart';
import '../common/room_light_warning_card.dart';
import 'sensor_telemetry_row.dart';

class ActivePrayerTopBar extends StatelessWidget {
  const ActivePrayerTopBar({
    super.key,
    required this.session,
    required this.config,
    required this.capabilities,
    required this.sample,
    required this.telemetry,
    required this.strings,
    required this.accentColor,
    required this.isCalibrating,
    required this.isLowAmbientLight,
    required this.showRoomLightWarning,
    required this.onExit,
    required this.onCalibrate,
  });

  final PrayerSessionState session;
  final SensorConfig config;
  final SensorCapabilities capabilities;
  final RawSensorSample? sample;
  final SensorFusionTelemetry telemetry;
  final AppStrings strings;
  final Color accentColor;
  final bool isCalibrating;
  final bool isLowAmbientLight;
  final bool showRoomLightWarning;
  final VoidCallback onExit;
  final VoidCallback onCalibrate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onExit,
                icon: const Icon(Icons.close_rounded),
                color: SalahPalette.textSecondary,
                tooltip: strings.exitPrayerTooltip,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            strings.prayerName(
                              session.prayer.id,
                              fallback: session.prayer.name,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SalahPalette.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          session.prayer.arabicName,
                          style: TextStyle(
                            color: accentColor,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      isCalibrating
                          ? strings.calibratingText
                          : strings.rakatSujudSummary(
                              session.totalRakats,
                              session.totalSujuds,
                            ),
                      style: TextStyle(
                        color: isCalibrating
                            ? SalahPalette.goldSoft
                            : SalahPalette.textMuted,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onCalibrate,
                icon: const Icon(Icons.my_location_rounded, size: 15),
                label: Text(strings.calibrateButton),
                style: TextButton.styleFrom(
                  foregroundColor: SalahPalette.textSecondary,
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          SensorTelemetryRow(
            config: config,
            capabilities: capabilities,
            sample: sample,
            telemetry: telemetry,
          ),
          if (showRoomLightWarning) ...[
            const SizedBox(height: 6),
            ActiveLightWarningStrip(
              isLowAmbientLight: isLowAmbientLight,
              message: strings.activeLightWarning(
                isLow: isLowAmbientLight,
                lux: sample?.ambientLux ?? 0.0,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
