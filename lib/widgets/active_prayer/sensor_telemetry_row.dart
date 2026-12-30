import 'package:material_ui/material_ui.dart';
import '../../models/prayer_models.dart';
import '../../services/salah_sensor_bridge.dart';
import '../../services/sensor_fusion_detector.dart';
import '../../theme/app_theme.dart';

class SensorTelemetryRow extends StatelessWidget {
  const SensorTelemetryRow({
    super.key,
    required this.config,
    required this.capabilities,
    required this.sample,
    required this.telemetry,
  });

  final SensorConfig config;
  final SensorCapabilities capabilities;
  final RawSensorSample? sample;
  final SensorFusionTelemetry telemetry;

  @override
  Widget build(BuildContext context) {
    final proxActive = config.useProximity &&
        (sample?.proximityEnabled == true || capabilities.hasProximity);
    final proxNear = sample?.proximityNear == true;

    final lightActive = config.useLight &&
        (sample?.lightEnabled == true || capabilities.hasLight);
    final lux = sample?.ambientLux ?? -1;

    final camActive = config.useCamera &&
        (sample?.cameraEnabled == true ||
            (capabilities.hasFrontCamera &&
                capabilities.cameraPermissionGranted));
    final luma = sample?.cameraLuma ?? -1;
    final camBackend =
        (sample?.cameraBackend != null && sample!.cameraBackend != 'none')
            ? sample!.cameraBackend.toUpperCase()
            : 'CAMERAX/2';

    return Row(
      children: [
        Expanded(
          child: SensorPill(
            label: 'PROX',
            value: !config.useProximity
                ? 'OFF'
                : proxNear
                    ? 'NEAR'
                    : proxActive
                        ? 'FAR'
                        : 'READY',
            triggered: telemetry.proximityScore > 0.5,
            enabled: config.useProximity,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: SensorPill(
            label: 'LIGHT',
            value: !config.useLight
                ? 'OFF'
                : lux >= 0
                    ? '${lux.toStringAsFixed(0)} lx'
                    : lightActive
                        ? 'LIVE'
                        : 'READY',
            triggered: telemetry.lightScore > 0.45,
            enabled: config.useLight,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: SensorPill(
            label: camBackend,
            value: !config.useCamera
                ? 'OFF'
                : luma >= 0
                    ? 'Y:${luma.toStringAsFixed(0)}'
                    : camActive
                        ? 'LIVE'
                        : 'READY',
            triggered: telemetry.cameraScore > 0.45,
            enabled: config.useCamera,
          ),
        ),
      ],
    );
  }
}

class SensorPill extends StatelessWidget {
  const SensorPill({
    super.key,
    required this.label,
    required this.value,
    required this.triggered,
    required this.enabled,
  });

  final String label;
  final String value;
  final bool triggered;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: triggered
            ? SalahPalette.emerald.withValues(alpha: 0.20)
            : SalahPalette.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: triggered
              ? SalahPalette.emeraldBright
              : SalahPalette.borderSubtle,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: !enabled
                      ? SalahPalette.textMuted
                      : triggered
                          ? SalahPalette.emeraldBright
                          : SalahPalette.tealGlow,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  color: enabled
                      ? SalahPalette.textSecondary
                      : SalahPalette.textMuted,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Flexible(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: triggered
                    ? SalahPalette.emeraldBright
                    : enabled
                        ? SalahPalette.textPrimary
                        : SalahPalette.textMuted,
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
