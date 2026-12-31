import 'dart:async';
import 'package:flutter/services.dart';
import '../models/app_version.dart';
import '../models/prayer_models.dart';
import 'contracts.dart';

class SensorCapabilities {
  const SensorCapabilities({
    this.hasProximity = false,
    this.proximityMaxRange = 5.0,
    this.hasLight = false,
    this.hasFrontCamera = false,
    this.cameraPermissionGranted = false,
    this.cameraBackend = 'none',
    this.isNativeSupported = false,
    this.appVersion = AppVersionInfo.versionName,
    this.appBuildNumber = AppVersionInfo.buildNumber,
  });

  factory SensorCapabilities.fromMap(Map<Object?, Object?> map) {
    final ver = (map['appVersion'] as String?)?.trim();
    return SensorCapabilities(
      hasProximity: map['hasProximity'] == true,
      proximityMaxRange:
          (map['proximityMaxRange'] as num?)?.toDouble() ?? 5.0,
      hasLight: map['hasLight'] == true,
      hasFrontCamera: map['hasFrontCamera'] == true,
      cameraPermissionGranted: map['cameraPermissionGranted'] == true,
      cameraBackend: (map['cameraBackend'] as String?) ?? 'none',
      isNativeSupported: true,
      appVersion: (ver != null && ver.isNotEmpty)
          ? ver
          : AppVersionInfo.versionName,
      appBuildNumber:
          (map['appBuildNumber'] as num?)?.toInt() ?? AppVersionInfo.buildNumber,
    );
  }

  final bool hasProximity;
  final double proximityMaxRange;
  final bool hasLight;
  final bool hasFrontCamera;
  final bool cameraPermissionGranted;
  final String cameraBackend;
  final bool isNativeSupported;
  final String appVersion;
  final int appBuildNumber;
}

class SalahSensorBridge
    implements
        ISensorCapabilityProvider,
        ISensorStreamGateway,
        ISimulatedSensorSink {
  static const MethodChannel _methodChannel =
      MethodChannel('com.salahcounter/sensors');
  static const EventChannel _eventChannel =
      EventChannel('com.salahcounter/sensor_events');

  final StreamController<RawSensorSample> _controller =
      StreamController<RawSensorSample>.broadcast();
  StreamSubscription<dynamic>? _nativeSubscription;

  @override
  Stream<RawSensorSample> get samples => _controller.stream;

  @override
  Future<SensorCapabilities> getCapabilities() async {
    await _ensureListening();
    try {
      final raw = await _methodChannel
          .invokeMethod<Map<Object?, Object?>>('getCapabilities');
      if (raw != null) {
        return SensorCapabilities.fromMap(raw);
      }
    } on MissingPluginException {
      // Non-Android host (e.g. unit test, desktop, or web preview)
    } on PlatformException {
      // Ignore platform errors and return fallback capabilities
    }
    return const SensorCapabilities();
  }

  @override
  Future<bool> requestCameraPermission() async {
    try {
      final granted =
          await _methodChannel.invokeMethod<bool>('requestCameraPermission');
      return granted ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<SensorCapabilities> startSensors(SensorConfig config) async {
    await _ensureListening();
    try {
      final raw = await _methodChannel
          .invokeMethod<Map<Object?, Object?>>('startSensors', {
        'useProximity': config.useProximity,
        'useLight': config.useLight,
        'useCamera': config.useCamera,
      });
      if (raw != null) {
        return SensorCapabilities.fromMap(raw);
      }
    } on MissingPluginException {
      return const SensorCapabilities();
    } on PlatformException {
      return const SensorCapabilities();
    }
    return const SensorCapabilities();
  }

  @override
  Future<SensorCapabilities> updateConfig(SensorConfig config) async {
    try {
      final raw = await _methodChannel
          .invokeMethod<Map<Object?, Object?>>('updateConfig', {
        'useProximity': config.useProximity,
        'useLight': config.useLight,
        'useCamera': config.useCamera,
      });
      if (raw != null) {
        return SensorCapabilities.fromMap(raw);
      }
    } on MissingPluginException {
      return const SensorCapabilities();
    } on PlatformException {
      return const SensorCapabilities();
    }
    return const SensorCapabilities();
  }

  @override
  Future<void> stopSensors() async {
    try {
      await _methodChannel.invokeMethod<void>('stopSensors');
    } on MissingPluginException {
      // No-op on non-native platforms
    } on PlatformException {
      // No-op
    }
  }

  /// Allows injecting simulated multi-sensor readings (for desktop preview or automated tests).
  @override
  void emitSimulatedSample(RawSensorSample sample) {
    if (!_controller.isClosed) {
      _controller.add(sample);
    }
  }

  Future<void> _ensureListening() async {
    if (_nativeSubscription != null) return;
    try {
      _nativeSubscription = _eventChannel.receiveBroadcastStream().listen(
        (dynamic event) {
          if (event is Map<Object?, Object?> && !_controller.isClosed) {
            _controller.add(RawSensorSample.fromMap(event));
          }
        },
        onError: (_) {},
      );
    } on MissingPluginException {
      _nativeSubscription = null;
    }
  }

  @override
  Future<void> dispose() async {
    await stopSensors();
    await _nativeSubscription?.cancel();
    _nativeSubscription = null;
    await _controller.close();
  }
}
