import 'dart:math' as math;
import '../models/prayer_models.dart';
import 'contracts.dart';

/// SRP + OCP Strategy 1: Evaluates Android/iOS hardware Sensor.TYPE_PROXIMITY.
class ProximitySignalEvaluator implements ISujudSignalEvaluator {
  @override
  SensorChannelKind get kind => SensorChannelKind.proximity;

  @override
  SignalEvaluationResult evaluate(
    RawSensorSample sample,
    SensorConfig config,
    SensorSensitivity sensitivity,
  ) {
    final usable =
        config.useProximity && sample.hasProximity && sample.proximityEnabled;
    if (!usable) {
      return const SignalEvaluationResult(
        kind: SensorChannelKind.proximity,
        score: 0.0,
        isContributing: false,
      );
    }
    return SignalEvaluationResult(
      kind: SensorChannelKind.proximity,
      score: sample.proximityNear ? 1.0 : 0.0,
      isContributing: true,
    );
  }

  @override
  void adaptBaseline(RawSensorSample sample, SensorConfig config) {
    // Hardware proximity is thresholded natively in cm.
  }

  @override
  void recalibrate() {}
}

/// SRP + OCP Strategy 2: Evaluates Android Sensor.TYPE_LIGHT ambient lux drop
/// when the torso/chest forms a canopy 10-25 cm over the phone on the prayer mat.
class AmbientLightSignalEvaluator implements ISujudSignalEvaluator {
  double _baselineLux = -1.0;

  double get baselineLux => _baselineLux;

  @override
  SensorChannelKind get kind => SensorChannelKind.ambientLight;

  double _minDropFor(SensorSensitivity sensitivity) {
    switch (sensitivity) {
      case SensorSensitivity.conservative:
        return 0.62;
      case SensorSensitivity.balanced:
        return 0.50;
      case SensorSensitivity.sensitive:
        return 0.38;
    }
  }

  @override
  SignalEvaluationResult evaluate(
    RawSensorSample sample,
    SensorConfig config,
    SensorSensitivity sensitivity,
  ) {
    final usable = config.useLight &&
        sample.hasLight &&
        sample.lightEnabled &&
        sample.ambientLux >= 0.0;

    if (!usable) {
      return SignalEvaluationResult(
        kind: SensorChannelKind.ambientLight,
        score: 0.0,
        isContributing: false,
        baseline: _baselineLux,
      );
    }

    if (_baselineLux < 0 && !sample.proximityNear) {
      _baselineLux = math.max(sample.ambientLux, 1.0);
    }

    // In dark rooms (< 6 lux), abstain so low ambient light never false-triggers.
    if (_baselineLux < 6.0) {
      return SignalEvaluationResult(
        kind: SensorChannelKind.ambientLight,
        score: 0.0,
        isContributing: false,
        baseline: _baselineLux,
      );
    }

    final minDrop = _minDropFor(sensitivity);
    final floorGate = minDrop * 0.65;
    final dropRatio =
        (1.0 - (sample.ambientLux / _baselineLux)).clamp(0.0, 1.0);

    double score = 0.0;
    if (dropRatio >= floorGate) {
      score = ((dropRatio - floorGate) / (1.0 - floorGate)).clamp(0.0, 1.0);
    }

    return SignalEvaluationResult(
      kind: SensorChannelKind.ambientLight,
      score: score,
      isContributing: true,
      baseline: _baselineLux,
    );
  }

  @override
  void adaptBaseline(RawSensorSample sample, SensorConfig config) {
    final usable = config.useLight &&
        sample.hasLight &&
        sample.lightEnabled &&
        sample.ambientLux >= 0.0;
    if (!usable) return;

    _baselineLux = _baselineLux < 0
        ? sample.ambientLux
        : (_baselineLux * 0.94) + (sample.ambientLux * 0.06);
  }

  @override
  void recalibrate() {
    _baselineLux = -1.0;
  }
}

/// SRP + OCP Strategy 3: Evaluates front-camera (CameraX / Camera2 / AVFoundation)
/// Y-plane luminance drop and wide-angle dark-pixel coverage ratio.
class CameraLuminanceSignalEvaluator implements ISujudSignalEvaluator {
  double _baselineLuma = -1.0;
  double _baselineDarkRatio = 0.0;

  double get baselineLuma => _baselineLuma;
  double get baselineDarkRatio => _baselineDarkRatio;

  @override
  SensorChannelKind get kind => SensorChannelKind.frontCamera;

  double _minDropFor(SensorSensitivity sensitivity) {
    switch (sensitivity) {
      case SensorSensitivity.conservative:
        return 0.52;
      case SensorSensitivity.balanced:
        return 0.42;
      case SensorSensitivity.sensitive:
        return 0.32;
    }
  }

  @override
  SignalEvaluationResult evaluate(
    RawSensorSample sample,
    SensorConfig config,
    SensorSensitivity sensitivity,
  ) {
    final usable = config.useCamera &&
        sample.hasCamera &&
        sample.cameraEnabled &&
        sample.cameraLuma >= 0.0;

    if (!usable) {
      return SignalEvaluationResult(
        kind: SensorChannelKind.frontCamera,
        score: 0.0,
        isContributing: false,
        baseline: _baselineLuma,
      );
    }

    if (_baselineLuma < 0 && !sample.proximityNear) {
      _baselineLuma = math.max(sample.cameraLuma, 1.0);
      _baselineDarkRatio = sample.cameraDarkRatio.clamp(0.0, 1.0);
    }

    if (_baselineLuma < 18.0) {
      return SignalEvaluationResult(
        kind: SensorChannelKind.frontCamera,
        score: 0.0,
        isContributing: false,
        baseline: _baselineLuma,
      );
    }

    final minDrop = _minDropFor(sensitivity);
    final floorGate = minDrop * 0.65;
    final lumaDrop =
        (1.0 - (sample.cameraLuma / _baselineLuma)).clamp(0.0, 1.0);
    final darkCoverageGain =
        (sample.cameraDarkRatio - _baselineDarkRatio).clamp(0.0, 1.0);

    double lumaComponent = 0.0;
    if (lumaDrop >= floorGate) {
      lumaComponent =
          ((lumaDrop - floorGate) / (1.0 - floorGate)).clamp(0.0, 1.0);
    }

    final coverageComponent = (darkCoverageGain / 0.55).clamp(0.0, 1.0);
    // Require dark-pixel canopy agreement so a distant standing body shadow
    // (where the upward-facing lens still sees bright ceiling pixels) does not
    // masquerade as a close chest-over-mat Sujud canopy.
    final blended = (0.58 * lumaComponent) + (0.42 * coverageComponent);
    final score = (darkCoverageGain >= 0.38
            ? math.max(lumaComponent, blended)
            : blended)
        .clamp(0.0, 1.0);

    return SignalEvaluationResult(
      kind: SensorChannelKind.frontCamera,
      score: score,
      isContributing: true,
      baseline: _baselineLuma,
    );
  }

  @override
  void adaptBaseline(RawSensorSample sample, SensorConfig config) {
    final usable = config.useCamera &&
        sample.hasCamera &&
        sample.cameraEnabled &&
        sample.cameraLuma >= 0.0;
    if (!usable) return;

    _baselineLuma = _baselineLuma < 0
        ? sample.cameraLuma
        : (_baselineLuma * 0.94) + (sample.cameraLuma * 0.06);
    _baselineDarkRatio =
        (_baselineDarkRatio * 0.94) + (sample.cameraDarkRatio * 0.06);
  }

  @override
  void recalibrate() {
    _baselineLuma = -1.0;
    _baselineDarkRatio = 0.0;
  }
}
