import 'package:flutter/foundation.dart';

import '../models/prayer_models.dart';
import '../services/contracts.dart';

/// MVVM ViewModel for Home setup state (selected prayer preset & custom Rakat count).
class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required this._settingsRepository,
    required IPrayerTimeAdvisor timeAdvisor,
  }) : _selectedPrayer = timeAdvisor.suggestPrayer(DateTime.now());

  final ISensorSettingsRepository _settingsRepository;

  PrayerSpec _selectedPrayer;
  int _customRakats = 2;

  PrayerSpec get selectedPrayer => _selectedPrayer;
  int get customRakats => _customRakats;

  Future<void> initialize() async {
    _customRakats = await _settingsRepository.loadCustomRakats();
    if (_selectedPrayer.id == PrayerPresetId.custom) {
      _selectedPrayer = _selectedPrayer.copyWithRakats(_customRakats);
    }
    notifyListeners();
  }

  void selectPrayer(PrayerSpec prayer) {
    if (prayer.id == PrayerPresetId.custom) {
      _selectedPrayer = prayer.copyWithRakats(_customRakats);
    } else {
      _selectedPrayer = prayer;
    }
    notifyListeners();
  }

  Future<void> setCustomRakats(int rakats) async {
    _customRakats = rakats.clamp(1, 20);
    await _settingsRepository.saveCustomRakats(_customRakats);
    if (_selectedPrayer.id == PrayerPresetId.custom) {
      _selectedPrayer = _selectedPrayer.copyWithRakats(_customRakats);
    }
    notifyListeners();
  }
}
