import 'dart:async';
import 'package:flutter/foundation.dart';

import '../models/prayer_models.dart';
import '../services/contracts.dart';
import '../services/sensor_fusion_detector.dart';
import 'history_view_model.dart';
import 'settings_view_model.dart';

/// MVVM ViewModel for the live Salah session, 3-sensor fusion stream, haptics, and countdown ratios.
class ActivePrayerViewModel extends ChangeNotifier {
  ActivePrayerViewModel({
    required this._capabilityProvider,
    required this._streamGateway,
    required this._simulationSink,
    required this._detector,
    required this._wakelockService,
    required this._hapticService,
    required this._settingsViewModel,
    required this._historyViewModel,
    required PrayerSpec initialPrayer,
  }) : _session = PrayerSessionState.initial(initialPrayer) {
    _sensorSub = _streamGateway.samples.listen(_onSensorSample);
  }

  final ISensorCapabilityProvider _capabilityProvider;
  final ISensorStreamGateway _streamGateway;
  final ISimulatedSensorSink? _simulationSink;
  final ISujudDetector _detector;
  final IWakelockService _wakelockService;
  final IHapticService _hapticService;
  final SettingsViewModel _settingsViewModel;
  final HistoryViewModel _historyViewModel;

  StreamSubscription<RawSensorSample>? _sensorSub;
  Timer? _simulationTimer;
  bool _isSimulatingCycle = false;

  PrayerSessionState _session;
  RawSensorSample? _latestSample;
  SensorFusionTelemetry _telemetry = SensorFusionTelemetry.idle;

  bool _isPrayerActive = false;
  bool _isCalibrating = false;
  bool _loggedCurrentSession = false;
  DateTime? _lastTapAt;

  PrayerSessionState get session => _session;
  RawSensorSample? get latestSample => _latestSample;
  SensorFusionTelemetry get telemetry => _telemetry;
  bool get isPrayerActive => _isPrayerActive;
  bool get isCalibrating => _isCalibrating;

  double get remainingRakatRatio => _session.totalRakats == 0
      ? 0.0
      : (_session.rakatsRemaining / _session.totalRakats).clamp(0.0, 1.0);

  double get sujudInRakatRatio =>
      (_session.sujudsRemainingInCurrentRakat / 2.0).clamp(0.0, 1.0);

  double get totalSujudRatio => _session.totalSujuds == 0
      ? 0.0
      : (_session.totalSujudsRemaining / _session.totalSujuds).clamp(0.0, 1.0);

  static const double sufficientAmbientLuxThreshold = 25.0;

  bool get isLowAmbientLight {
    final config = _settingsViewModel.config;
    final sample = _latestSample;
    return config.useLight &&
        sample != null &&
        sample.lightEnabled &&
        sample.ambientLux >= 0 &&
        sample.ambientLux < sufficientAmbientLuxThreshold;
  }

  /// True when room lighting has been measured at a sufficient level (>= 25 lux,
  /// or an already-established open-mat baseline >= 25 lux so temporary Sujud
  /// shadows never re-show the room-light warning mid-prayer).
  bool get hasEnoughAmbientLight {
    final config = _settingsViewModel.config;
    final sample = _latestSample;
    if (_isPrayerActive &&
        config.useLight &&
        _detector.baselineLux >= sufficientAmbientLuxThreshold) {
      return true;
    }
    if (sample == null) return false;
    if (config.useLight &&
        sample.lightEnabled &&
        !_telemetry.isOccludedInSujud &&
        sample.ambientLux >= sufficientAmbientLuxThreshold) {
      return true;
    }
    if ((!sample.hasLight || !config.useLight) &&
        config.useCamera &&
        sample.cameraEnabled &&
        !_telemetry.isOccludedInSujud &&
        sample.cameraLuma >= 45.0) {
      return true;
    }
    return false;
  }

  bool get shouldShowRoomLightWarning => !hasEnoughAmbientLight;

  void syncIdlePrayer(PrayerSpec prayer) {
    if (!_isPrayerActive) {
      _session = PrayerSessionState.initial(prayer);
      _loggedCurrentSession = false;
      notifyListeners();
    }
  }

  Future<void> startPrayerSession(PrayerSpec prayer) async {
    final config = _settingsViewModel.config;
    final caps = _settingsViewModel.capabilities;

    _session = PrayerSessionState.initial(prayer);
    _loggedCurrentSession = false;
    _isPrayerActive = true;
    _detector.recalibrate();
    _detector.resetSession();
    _telemetry = SensorFusionTelemetry.idle;
    _startBriefCalibrationIndicator();
    notifyListeners();

    if (config.useCamera &&
        caps.hasFrontCamera &&
        !caps.cameraPermissionGranted) {
      await _capabilityProvider.requestCameraPermission();
    }

    await _wakelockService.setEnabled(config.keepScreenAwake);
    final updatedCaps = await _streamGateway.startSensors(config);
    _settingsViewModel.syncCapabilities(updatedCaps);
    notifyListeners();
  }

  void recalibrateMatSensors() {
    _detector.recalibrate();
    _telemetry = SensorFusionTelemetry.idle;
    _startBriefCalibrationIndicator();
    notifyListeners();
  }

  void _startBriefCalibrationIndicator() {
    _isCalibrating = true;
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      _isCalibrating = false;
      notifyListeners();
    });
  }

  Future<void> stopPrayerSession() async {
    _simulationTimer?.cancel();
    _isSimulatingCycle = false;
    _isPrayerActive = false;
    _telemetry = SensorFusionTelemetry.idle;
    notifyListeners();

    await _streamGateway.stopSensors();
    await _wakelockService.setEnabled(false);
    notifyListeners();
  }

  void resetCurrentSession() {
    _session = _session.reset();
    _loggedCurrentSession = false;
    _detector.recalibrate();
    _detector.resetSession();
    _telemetry = SensorFusionTelemetry.idle;
    notifyListeners();
  }

  void handleScreenTapFallback() {
    final config = _settingsViewModel.config;
    if (!_isPrayerActive || !config.tapFallbackEnabled || _session.isComplete) {
      return;
    }
    final now = DateTime.now();
    if (_lastTapAt != null &&
        now.difference(_lastTapAt!).inMilliseconds < 900) {
      return;
    }
    _lastTapAt = now;
    _applySujudCount(SujudTriggerSource.screenTap);
  }

  void incrementManualSujud() {
    if (_session.isComplete) return;
    _applySujudCount(SujudTriggerSource.manualButton);
  }

  void undoSujud() {
    if (_session.completedSujuds <= 0) return;
    _session = _session.undoLastSujud();
    if (!_session.isComplete) {
      _loggedCurrentSession = false;
    }
    if (_settingsViewModel.config.hapticsEnabled) {
      _hapticService.onUndo();
    }
    notifyListeners();
  }

  void simulateSujudCanopyCycle() {
    final sink = _simulationSink;
    if (sink == null || !_isPrayerActive || _session.isComplete) return;
    final config = _settingsViewModel.config;

    _simulationTimer?.cancel();
    _isSimulatingCycle = true;

    final baseTime = DateTime.now().millisecondsSinceEpoch;
    if (_detector.baselineLux < 0) {
      sink.emitSimulatedSample(
        RawSensorSample(
          timestampMs: baseTime,
          hasProximity: true,
          proximityEnabled: config.useProximity,
          proximityNear: false,
          proximityDistanceCm: 5.0,
          hasLight: true,
          lightEnabled: config.useLight,
          ambientLux: 180.0,
          hasCamera: true,
          cameraEnabled: config.useCamera,
          cameraLuma: 145.0,
          cameraDarkRatio: 0.08,
          cameraBackend: 'camerax',
        ),
      );
    }

    int step = 0;
    _simulationTimer =
        Timer.periodic(const Duration(milliseconds: 160), (timer) {
      step++;
      final ts = DateTime.now().millisecondsSinceEpoch;
      if (step <= 6) {
        sink.emitSimulatedSample(
          RawSensorSample(
            timestampMs: ts,
            hasProximity: true,
            proximityEnabled: config.useProximity,
            proximityNear: true,
            proximityDistanceCm: 0.0,
            hasLight: true,
            lightEnabled: config.useLight,
            ambientLux: 14.0,
            hasCamera: true,
            cameraEnabled: config.useCamera,
            cameraLuma: 22.0,
            cameraDarkRatio: 0.88,
            cameraBackend: 'camerax',
          ),
        );
      } else if (step <= 10) {
        sink.emitSimulatedSample(
          RawSensorSample(
            timestampMs: ts,
            hasProximity: true,
            proximityEnabled: config.useProximity,
            proximityNear: false,
            proximityDistanceCm: 5.0,
            hasLight: true,
            lightEnabled: config.useLight,
            ambientLux: 180.0,
            hasCamera: true,
            cameraEnabled: config.useCamera,
            cameraLuma: 145.0,
            cameraDarkRatio: 0.08,
            cameraBackend: 'camerax',
          ),
        );
      } else {
        _isSimulatingCycle = false;
        timer.cancel();
      }
    });
  }

  void _onSensorSample(RawSensorSample sample) {
    _latestSample = sample;
    if (!_isPrayerActive) {
      notifyListeners();
      return;
    }

    final result = _detector.processSample(
      sample,
      _settingsViewModel.config,
      postureHint: _isSimulatingCycle
          ? SalahPostureHint.standingOrRuku
          : _session.postureHint,
    );
    _telemetry = result;

    if (result.triggeredSujud && !_session.isComplete) {
      _applySujudCount(
        result.triggerSource ?? SujudTriggerSource.sensorFusion,
      );
    } else {
      notifyListeners();
    }
  }

  void _applySujudCount(SujudTriggerSource source) {
    final prevRakatsDone = _session.completedRakats;
    _session = _session.recordSujud(source: source);

    if (_settingsViewModel.config.hapticsEnabled) {
      if (_session.isComplete) {
        _hapticService.onPrayerCompleted();
      } else if (_session.completedRakats > prevRakatsDone) {
        _hapticService.onRakatCompleted();
      } else {
        _hapticService.onSujudCounted();
      }
    }

    if (_session.isComplete && !_loggedCurrentSession) {
      _loggedCurrentSession = true;
      unawaited(_historyViewModel.recordCompletedPrayer(_session.prayer));
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _simulationTimer?.cancel();
    unawaited(_sensorSub?.cancel());
    unawaited(_streamGateway.dispose());
    super.dispose();
  }
}
