import 'package:flutter/foundation.dart';

import '../l10n/app_strings.dart';
import '../models/app_version.dart';
import '../models/prayer_models.dart';
import '../services/contracts.dart';
import '../services/salah_sensor_bridge.dart';

/// MVVM ViewModel for app language, 3-sensor configuration, permissions, and version info.
class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel({
    required this._settingsRepository,
    required this._capabilityProvider,
    required this._streamGateway,
    required this._detector,
    required this._wakelockService,
  });

  final ISensorSettingsRepository _settingsRepository;
  final ISensorCapabilityProvider _capabilityProvider;
  final ISensorStreamGateway _streamGateway;
  final ISujudDetector _detector;
  final IWakelockService _wakelockService;

  SensorConfig _config = const SensorConfig();
  AppLanguage _language = AppLanguage.bangla;
  SensorCapabilities _capabilities = const SensorCapabilities();

  SensorConfig get config => _config;
  AppLanguage get language => _language;
  AppStrings get strings => AppStrings(_language);
  SensorCapabilities get capabilities => _capabilities;

  String get appVersionShort =>
      AppVersionInfo.formatShort(_capabilities.appVersion);

  String get appVersionFull => AppVersionInfo.formatFull(
        _capabilities.appVersion,
        _capabilities.appBuildNumber,
      );

  bool get needsProximityPermission =>
      (!_capabilities.isNativeSupported || _capabilities.hasProximity) &&
      !_config.useProximity;

  bool get needsLightPermission =>
      (!_capabilities.isNativeSupported || _capabilities.hasLight) &&
      !_config.useLight;

  bool get needsCameraOsPermission =>
      _capabilities.isNativeSupported &&
      _capabilities.hasFrontCamera &&
      !_capabilities.cameraPermissionGranted;

  bool get needsCameraToggle =>
      (!_capabilities.isNativeSupported || _capabilities.hasFrontCamera) &&
      !_config.useCamera;

  bool get needsCameraPermission =>
      needsCameraToggle || needsCameraOsPermission;

  bool get needsAnySensorPermission =>
      needsProximityPermission ||
      needsLightPermission ||
      needsCameraPermission;

  bool get needsHighSensitivity =>
      _config.sensitivity != SensorSensitivity.sensitive;

  bool get showHomeSensorSetupBanner =>
      needsAnySensorPermission || needsHighSensitivity;

  Future<void> refreshCapabilities() async {
    _capabilities = await _capabilityProvider.getCapabilities();
    notifyListeners();
  }

  Future<void> initialize() async {
    _config = await _settingsRepository.loadSensorConfig();
    _language = await _settingsRepository.loadLanguage();
    _detector.setSensitivity(_config.sensitivity);
    _capabilities = await _capabilityProvider.getCapabilities();
    notifyListeners();
  }

  void syncCapabilities(SensorCapabilities updated) {
    _capabilities = updated;
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage newLanguage) async {
    if (_language == newLanguage) return;
    _language = newLanguage;
    await _settingsRepository.saveLanguage(newLanguage);
    notifyListeners();
  }

  Future<void> toggleLanguage() => setLanguage(
        _language == AppLanguage.bangla
            ? AppLanguage.english
            : AppLanguage.bangla,
      );

  Future<bool> requestCameraPermission({required bool isPrayerActive}) async {
    final granted = await _capabilityProvider.requestCameraPermission();
    _capabilities = await _capabilityProvider.getCapabilities();
    if (granted && isPrayerActive) {
      _capabilities = await _streamGateway.updateConfig(_config);
    }
    notifyListeners();
    return granted;
  }

  Future<void> updateConfig(
    SensorConfig newConfig, {
    required bool isPrayerActive,
  }) async {
    final wantsCameraPermission = newConfig.useCamera &&
        !_config.useCamera &&
        _capabilities.hasFrontCamera &&
        !_capabilities.cameraPermissionGranted;

    _config = newConfig;
    _detector.setSensitivity(_config.sensitivity);
    await _settingsRepository.saveSensorConfig(_config);

    if (wantsCameraPermission) {
      await _capabilityProvider.requestCameraPermission();
    }

    if (isPrayerActive) {
      _capabilities = await _streamGateway.updateConfig(_config);
      await _wakelockService.setEnabled(_config.keepScreenAwake);
    } else {
      _capabilities = await _capabilityProvider.getCapabilities();
    }
    notifyListeners();
  }
}
