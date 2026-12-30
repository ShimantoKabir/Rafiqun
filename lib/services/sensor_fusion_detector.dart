import 'dart:math' as math;
import '../models/prayer_models.dart';
import 'contracts.dart';
import 'signal_evaluators.dart';

class SensorFusionTelemetry {
  const SensorFusionTelemetry({
    required this.fusedConfidence,
    required this.proximityScore,
    required this.lightScore,
    required this.cameraScore,
    required this.holdProgress,
    required this.isOccludedInSujud,
    required this.baselineLux,
    required this.baselineLuma,
    required this.baselineDarkRatio,
    required this.activeSensorCount,
    this.triggeredSujud = false,
    this.triggerSource,
  });

  static const SensorFusionTelemetry idle = SensorFusionTelemetry(
    fusedConfidence: 0.0,
    proximityScore: 0.0,
    lightScore: 0.0,
    cameraScore: 0.0,
    holdProgress: 0.0,
    isOccludedInSujud: false,
    baselineLux: -1.0,
    baselineLuma: -1.0,
    baselineDarkRatio: 0.0,
    activeSensorCount: 0,
  );

  final double fusedConfidence;
  final double proximityScore;
  final double lightScore;
  final double cameraScore;
  final double holdProgress;
  final bool isOccludedInSujud;
  final double baselineLux;
  final double baselineLuma;
  final double baselineDarkRatio;
  final int activeSensorCount;
  final bool triggeredSujud;
  final SujudTriggerSource? triggerSource;
}

/// OCP + DIP + SRP: Coordinates pluggable [ISujudSignalEvaluator] strategies
/// and applies temporal hold, hysteresis latch, and inter-Sujud cooldown.
class SensorFusionDetector implements ISujudDetector {
  SensorFusionDetector({
    SensorSensitivity initialSensitivity = SensorSensitivity.balanced,
    List<ISujudSignalEvaluator>? evaluators,
  })  : _sensitivity = initialSensitivity,
        _evaluators = evaluators ??
            [
              ProximitySignalEvaluator(),
              AmbientLightSignalEvaluator(),
              CameraLuminanceSignalEvaluator(),
            ];

  final List<ISujudSignalEvaluator> _evaluators;
  SensorSensitivity _sensitivity;

  bool _latchedInSujud = false;
  int? _candidateStartMs;
  int? _clearStartMs;
  int? _lastTriggerMs;

  // Post-2nd-Rakat (1st Tashahhud) sit-to-stand transition state
  bool _wasInTashahhud = false;
  int? _tashahhudUncoveredStartMs;
  int _tashahhudSittingMs = 0;
  bool _stoodUpFromTashahhud = false;
  int? _tashahhudMotionStartMs;
  bool _tashahhudSawMildDip = false;
  int? _postStandSettleUntilMs;
  int? _steadyStandingShadowStartMs;

  @override
  SensorSensitivity get sensitivity => _sensitivity;

  @override
  double get baselineLux {
    for (final evaluator in _evaluators) {
      if (evaluator is AmbientLightSignalEvaluator) {
        return evaluator.baselineLux;
      }
    }
    return -1.0;
  }

  @override
  double get baselineLuma {
    for (final evaluator in _evaluators) {
      if (evaluator is CameraLuminanceSignalEvaluator) {
        return evaluator.baselineLuma;
      }
    }
    return -1.0;
  }

  double get _baselineDarkRatio {
    for (final evaluator in _evaluators) {
      if (evaluator is CameraLuminanceSignalEvaluator) {
        return evaluator.baselineDarkRatio;
      }
    }
    return 0.0;
  }

  @override
  bool get isInSujud => _latchedInSujud;

  @override
  void setSensitivity(SensorSensitivity value) {
    _sensitivity = value;
  }

  @override
  void recalibrate() {
    for (final evaluator in _evaluators) {
      evaluator.recalibrate();
    }
    _latchedInSujud = false;
    _candidateStartMs = null;
    _clearStartMs = null;
    _steadyStandingShadowStartMs = null;
  }

  @override
  void resetSession() {
    _latchedInSujud = false;
    _candidateStartMs = null;
    _clearStartMs = null;
    _lastTriggerMs = null;
    _resetTashahhudTracking();
    _steadyStandingShadowStartMs = null;
  }

  void _resetTashahhudTracking() {
    _wasInTashahhud = false;
    _tashahhudUncoveredStartMs = null;
    _tashahhudSittingMs = 0;
    _stoodUpFromTashahhud = false;
    _tashahhudMotionStartMs = null;
    _tashahhudSawMildDip = false;
    _postStandSettleUntilMs = null;
  }

  int get _requiredHoldMs {
    switch (_sensitivity) {
      case SensorSensitivity.conservative:
        return 800;
      case SensorSensitivity.balanced:
        return 600;
      case SensorSensitivity.sensitive:
        return 450;
    }
  }

  static const int _requiredClearReleaseMs = 350;
  static const int _interSujudCooldownMs = 1450;
  static const int _minTashahhudSitConfirmMs = 2000;
  static const int _tashahhudStandGuardHoldMs = 2500;
  static const int _postStandSettleDurationMs = 1800;
  static const int _steadyShadowNormalizeMs = 2200;

  double get _enterThreshold {
    switch (_sensitivity) {
      case SensorSensitivity.conservative:
        return 0.68;
      case SensorSensitivity.balanced:
        return 0.56;
      case SensorSensitivity.sensitive:
        return 0.44;
    }
  }

  double get _releaseThreshold => _enterThreshold * 0.58;

  @override
  SensorFusionTelemetry processSample(
    RawSensorSample sample,
    SensorConfig config, {
    SalahPostureHint postureHint = SalahPostureHint.standingOrRuku,
  }) {
    final nowMs = sample.timestampMs;
    final isSittingTashahhud =
        postureHint == SalahPostureHint.sitFirstTashahhud;
    final isSittingPosture = isSittingTashahhud ||
        postureHint == SalahPostureHint.sitBetweenSujud;

    if (isSittingTashahhud && !_wasInTashahhud) {
      _resetTashahhudTracking();
      _wasInTashahhud = true;
    } else if (!isSittingTashahhud && _wasInTashahhud) {
      _resetTashahhudTracking();
    }

    double proxScore = 0.0;
    double lightScore = 0.0;
    double cameraScore = 0.0;
    bool lightContributing = false;
    bool cameraContributing = false;
    int activeSensors = 0;

    for (final evaluator in _evaluators) {
      final result = evaluator.evaluate(sample, config, _sensitivity);
      if (result.isContributing) {
        activeSensors++;
      }
      switch (result.kind) {
        case SensorChannelKind.proximity:
          proxScore = result.score;
        case SensorChannelKind.ambientLight:
          lightScore = result.score;
          lightContributing = result.isContributing;
        case SensorChannelKind.frontCamera:
          cameraScore = result.score;
          cameraContributing = result.isContributing;
      }
    }

    double opticalScore = 0.0;
    if (lightContributing && cameraContributing) {
      opticalScore = (0.46 * lightScore) + (0.54 * cameraScore);
      if (lightScore > 0.55 && cameraScore > 0.55) {
        opticalScore = math.min(1.0, opticalScore + 0.14);
      }
    } else if (lightContributing) {
      opticalScore = lightScore;
    } else if (cameraContributing) {
      opticalScore = cameraScore;
    }

    double fused = opticalScore;
    if (proxScore >= 1.0) {
      if (lightContributing &&
          cameraContributing &&
          opticalScore < 0.12 &&
          baselineLux > 40.0) {
        fused = 0.72;
      } else {
        fused = 1.0;
      }
    }

    final inPostStandSettle =
        _postStandSettleUntilMs != null && nowMs < _postStandSettleUntilMs!;

    // Adapt open-mat baselines only when standing in Qiyam, or downward if room dims.
    // Freezing upward baseline drift while sitting (Jalsa / 1st Tashahhud) prevents
    // bright unshadowed ceiling light during a 20-45s Tashahhud sit from inflating
    // the baseline and false-triggering Sujud as soon as the user stands up for Rakat 3.
    if (!_latchedInSujud && proxScore == 0.0) {
      final hasNoBaselineYet = baselineLux < 0 && baselineLuma < 0;
      final standingQiyamPhase = !isSittingPosture || _stoodUpFromTashahhud;

      if (fused < 0.15) {
        _steadyStandingShadowStartMs = null;
        if (standingQiyamPhase || hasNoBaselineYet) {
          for (final evaluator in _evaluators) {
            evaluator.adaptBaseline(sample, config);
          }
        } else {
          final nonInflatingLight =
              baselineLux < 0 || sample.ambientLux <= baselineLux;
          final nonInflatingCam =
              baselineLuma < 0 || sample.cameraLuma <= baselineLuma;
          if (nonInflatingLight && nonInflatingCam) {
            for (final evaluator in _evaluators) {
              evaluator.adaptBaseline(sample, config);
            }
          }
        }
      } else if (standingQiyamPhase &&
          (inPostStandSettle || fused < _enterThreshold)) {
        _steadyStandingShadowStartMs ??= nowMs;
        if (inPostStandSettle ||
            (nowMs - _steadyStandingShadowStartMs!) >=
                _steadyShadowNormalizeMs) {
          for (final evaluator in _evaluators) {
            evaluator.adaptBaseline(sample, config);
          }
        }
      } else {
        _steadyStandingShadowStartMs = null;
      }
    } else {
      _steadyStandingShadowStartMs = null;
    }

    // Track 1st Tashahhud sitting duration and absorb the Sit -> Stand Up motion
    if (isSittingTashahhud && !_latchedInSujud && !_stoodUpFromTashahhud) {
      final isClearNow = fused <= _releaseThreshold && proxScore == 0.0;
      if (isClearNow) {
        if (_tashahhudMotionStartMs != null) {
          // Transient forward-lean / garment sweep while rising from Tashahhud just cleared.
          _stoodUpFromTashahhud = true;
          _tashahhudMotionStartMs = null;
          _tashahhudSawMildDip = false;
          _postStandSettleUntilMs = nowMs + _postStandSettleDurationMs;
          _candidateStartMs = null;
        } else if (_tashahhudSawMildDip &&
            _tashahhudSittingMs >= _minTashahhudSitConfirmMs &&
            fused < 0.08) {
          _stoodUpFromTashahhud = true;
          _tashahhudSawMildDip = false;
        } else {
          _tashahhudUncoveredStartMs ??= nowMs;
          _tashahhudSittingMs = math.max(
            _tashahhudSittingMs,
            nowMs - _tashahhudUncoveredStartMs!,
          );
        }
      } else if (_tashahhudSittingMs >= _minTashahhudSitConfirmMs) {
        if (fused >= _releaseThreshold || proxScore > 0.0) {
          _tashahhudMotionStartMs ??= nowMs;
        } else if (fused >= 0.14) {
          _tashahhudSawMildDip = true;
        }
      }
    }

    final settledNow =
        _postStandSettleUntilMs != null && nowMs < _postStandSettleUntilMs!;
    final guardingTashahhudStandUp = isSittingTashahhud &&
        !_stoodUpFromTashahhud &&
        _tashahhudSittingMs >= _minTashahhudSitConfirmMs;

    final effectiveEnterThreshold =
        (guardingTashahhudStandUp && proxScore == 0.0)
            ? math.max(_enterThreshold, 0.78)
            : _enterThreshold;
    final effectiveHoldMs = guardingTashahhudStandUp
        ? _tashahhudStandGuardHoldMs
        : _requiredHoldMs;

    bool triggeredNow = false;
    SujudTriggerSource? source;
    double holdProgress = 0.0;

    if (!_latchedInSujud) {
      final cooldownPassed = !settledNow &&
          (_lastTriggerMs == null ||
              (nowMs - _lastTriggerMs!) >= _interSujudCooldownMs);

      if (fused >= effectiveEnterThreshold && cooldownPassed) {
        _candidateStartMs ??= nowMs;
        final heldMs = math.max(0, nowMs - _candidateStartMs!);
        if (guardingTashahhudStandUp && heldMs < 1400) {
          holdProgress = 0.0;
        } else {
          holdProgress = (heldMs / effectiveHoldMs).clamp(0.0, 1.0);
        }

        if (heldMs >= effectiveHoldMs) {
          _latchedInSujud = true;
          _candidateStartMs = null;
          _clearStartMs = null;
          _lastTriggerMs = nowMs;
          _tashahhudMotionStartMs = null;
          triggeredNow = true;
          holdProgress = 1.0;

          if (proxScore > 0.5 && opticalScore > 0.4) {
            source = SujudTriggerSource.sensorFusion;
          } else if (proxScore > 0.5) {
            source = SujudTriggerSource.proximitySensor;
          } else {
            source = SujudTriggerSource.lightAndCamera;
          }
        }
      } else {
        _candidateStartMs = null;
        holdProgress = 0.0;
      }
    } else {
      holdProgress = 1.0;
      if (fused <= _releaseThreshold && proxScore == 0.0) {
        _clearStartMs ??= nowMs;
        final clearMs = math.max(0, nowMs - _clearStartMs!);
        if (clearMs >= _requiredClearReleaseMs) {
          _latchedInSujud = false;
          _clearStartMs = null;
          holdProgress = 0.0;
          if (isSittingTashahhud && !_stoodUpFromTashahhud) {
            _tashahhudUncoveredStartMs = nowMs;
          }
        }
      } else {
        _clearStartMs = null;
      }
    }

    return SensorFusionTelemetry(
      fusedConfidence: fused,
      proximityScore: proxScore,
      lightScore: lightScore,
      cameraScore: cameraScore,
      holdProgress: holdProgress,
      isOccludedInSujud: _latchedInSujud,
      baselineLux: baselineLux,
      baselineLuma: baselineLuma,
      baselineDarkRatio: _baselineDarkRatio,
      activeSensorCount: activeSensors,
      triggeredSujud: triggeredNow,
      triggerSource: source,
    );
  }
}
