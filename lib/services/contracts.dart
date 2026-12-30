import '../models/prayer_models.dart';
import 'salah_sensor_bridge.dart';
import 'sensor_fusion_detector.dart';

/// ISP: Segregated capability query contract.
abstract interface class ISensorCapabilityProvider {
  Future<SensorCapabilities> getCapabilities();
  Future<bool> requestCameraPermission();
}

/// ISP: Segregated live hardware sensor stream lifecycle contract.
abstract interface class ISensorStreamGateway {
  Stream<RawSensorSample> get samples;
  Future<SensorCapabilities> startSensors(SensorConfig config);
  Future<SensorCapabilities> updateConfig(SensorConfig config);
  Future<void> stopSensors();
  Future<void> dispose();
}

/// ISP: Optional simulation sink for emulators, desktop previews, and tests.
abstract interface class ISimulatedSensorSink {
  void emitSimulatedSample(RawSensorSample sample);
}

enum SensorChannelKind {
  proximity,
  ambientLight,
  frontCamera,
}

class SignalEvaluationResult {
  const SignalEvaluationResult({
    required this.kind,
    required this.score,
    required this.isContributing,
    this.baseline = -1.0,
  });

  final SensorChannelKind kind;
  final double score;
  final bool isContributing;
  final double baseline;
}

/// OCP: Strategy contract for evaluating an individual physical sensor channel.
/// New sensors (e.g., ToF depth, barometer, or IMU) can be added by implementing
/// this interface without modifying the fusion coordinator.
abstract interface class ISujudSignalEvaluator {
  SensorChannelKind get kind;

  SignalEvaluationResult evaluate(
    RawSensorSample sample,
    SensorConfig config,
    SensorSensitivity sensitivity,
  );

  void adaptBaseline(RawSensorSample sample, SensorConfig config);

  void recalibrate();
}

/// DIP: High-level Sujud detection contract consumed by application controllers.
abstract interface class ISujudDetector {
  SensorSensitivity get sensitivity;
  double get baselineLux;
  double get baselineLuma;
  bool get isInSujud;

  void setSensitivity(SensorSensitivity value);
  void recalibrate();
  void resetSession();

  SensorFusionTelemetry processSample(
    RawSensorSample sample,
    SensorConfig config, {
    SalahPostureHint postureHint = SalahPostureHint.standingOrRuku,
  });
}

/// ISP: Segregated repository for prayer completion history.
abstract interface class IPrayerHistoryRepository {
  Future<List<CompletedPrayerRecord>> loadHistory();
  Future<List<CompletedPrayerRecord>> addCompletedPrayer(
    PrayerSpec prayer, {
    DateTime? completedAt,
  });
  Future<List<CompletedPrayerRecord>> deleteCompletedPrayer(String recordId);
  Future<void> clearHistory();
}

/// ISP: Segregated repository for user sensor, language & custom Rakat preferences.
abstract interface class ISensorSettingsRepository {
  Future<SensorConfig> loadSensorConfig();
  Future<void> saveSensorConfig(SensorConfig config);
  Future<int> loadCustomRakats();
  Future<void> saveCustomRakats(int rakats);
  Future<AppLanguage> loadLanguage();
  Future<void> saveLanguage(AppLanguage language);
}

/// DIP: Screen wake-lock abstraction.
abstract interface class IWakelockService {
  Future<void> setEnabled(bool enabled);
}

/// DIP: Tactile feedback abstraction.
abstract interface class IHapticService {
  void onSujudCounted();
  void onRakatCompleted();
  void onPrayerCompleted();
  void onUndo();
}

/// SRP / OCP: Strategy for recommending the active daily Fard prayer for a given time.
abstract interface class IPrayerTimeAdvisor {
  PrayerSpec suggestPrayer(DateTime now);
}
