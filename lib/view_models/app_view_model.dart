import 'package:flutter/foundation.dart';

import '../l10n/app_strings.dart';
import '../models/prayer_models.dart';
import '../services/contracts.dart';
import '../services/device_services.dart';
import '../services/prayer_storage_service.dart';
import '../services/salah_sensor_bridge.dart';
import '../services/sensor_fusion_detector.dart';
import 'active_prayer_view_model.dart';
import 'history_view_model.dart';
import 'home_view_model.dart';
import 'islamic_ruling_view_model.dart';
import 'settings_view_model.dart';

/// Root MVVM Coordinator composing focused, single-responsibility ViewModels.
class AppViewModel extends ChangeNotifier {
  factory AppViewModel({
    SalahSensorBridge? sensorBridge,
    PrayerStorageService? storage,
    ISensorCapabilityProvider? capabilityProvider,
    ISensorStreamGateway? streamGateway,
    ISimulatedSensorSink? simulationSink,
    ISujudDetector? detector,
    IPrayerHistoryRepository? historyRepository,
    ISensorSettingsRepository? settingsRepository,
    IWakelockService? wakelockService,
    IHapticService? hapticService,
    IPrayerTimeAdvisor? timeAdvisor,
  }) {
    final defaultBridge = (capabilityProvider == null || streamGateway == null)
        ? (sensorBridge ?? SalahSensorBridge())
        : null;
    final defaultStorage =
        (historyRepository == null || settingsRepository == null)
            ? (storage ?? PrayerStorageService())
            : null;

    final resolvedCapProvider = capabilityProvider ?? defaultBridge!;
    final resolvedStreamGateway = streamGateway ?? defaultBridge!;
    final resolvedSimSink = simulationSink ?? sensorBridge ?? defaultBridge;
    final resolvedDetector = detector ?? SensorFusionDetector();
    final resolvedHistoryRepo = historyRepository ?? defaultStorage!;
    final resolvedSettingsRepo = settingsRepository ?? defaultStorage!;
    final resolvedWakelock = wakelockService ?? const DeviceWakelockService();
    final resolvedHaptics = hapticService ?? const DeviceHapticService();
    final resolvedTimeAdvisor =
        timeAdvisor ?? const DefaultPrayerTimeAdvisor();

    final settingsVM = SettingsViewModel(
      settingsRepository: resolvedSettingsRepo,
      capabilityProvider: resolvedCapProvider,
      streamGateway: resolvedStreamGateway,
      detector: resolvedDetector,
      wakelockService: resolvedWakelock,
    );

    final historyVM = HistoryViewModel(
      historyRepository: resolvedHistoryRepo,
    );

    final homeVM = HomeViewModel(
      settingsRepository: resolvedSettingsRepo,
      timeAdvisor: resolvedTimeAdvisor,
    );

    final activePrayerVM = ActivePrayerViewModel(
      capabilityProvider: resolvedCapProvider,
      streamGateway: resolvedStreamGateway,
      simulationSink: resolvedSimSink,
      detector: resolvedDetector,
      wakelockService: resolvedWakelock,
      hapticService: resolvedHaptics,
      settingsViewModel: settingsVM,
      historyViewModel: historyVM,
      initialPrayer: homeVM.selectedPrayer,
    );

    return AppViewModel._(
      settings: settingsVM,
      history: historyVM,
      home: homeVM,
      activePrayer: activePrayerVM,
    );
  }

  AppViewModel._({
    required this.settings,
    required this.history,
    required this.home,
    required this.activePrayer,
  }) {
    settings.addListener(_onChildChanged);
    history.addListener(_onChildChanged);
    home.addListener(_onHomeSelectionChanged);
    activePrayer.addListener(_onChildChanged);
  }

  final SettingsViewModel settings;
  final HistoryViewModel history;
  final HomeViewModel home;
  final ActivePrayerViewModel activePrayer;

  IslamicRulingViewModel get islamicRuling =>
      IslamicRulingViewModel(settings.language);

  AppLanguage get language => settings.language;
  AppStrings get strings => settings.strings;
  bool get isPrayerActive => activePrayer.isPrayerActive;

  void _onHomeSelectionChanged() {
    activePrayer.syncIdlePrayer(home.selectedPrayer);
    notifyListeners();
  }

  void _onChildChanged() {
    notifyListeners();
  }

  Future<void> initialize() async {
    await Future.wait([
      settings.initialize(),
      history.initialize(),
      home.initialize(),
    ]);
    activePrayer.syncIdlePrayer(home.selectedPrayer);
  }

  Future<void> startSelectedPrayer() =>
      activePrayer.startPrayerSession(home.selectedPrayer);

  @override
  void dispose() {
    settings.removeListener(_onChildChanged);
    history.removeListener(_onChildChanged);
    home.removeListener(_onHomeSelectionChanged);
    activePrayer.removeListener(_onChildChanged);
    activePrayer.dispose();
    settings.dispose();
    history.dispose();
    home.dispose();
    super.dispose();
  }
}
