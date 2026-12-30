import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../models/prayer_models.dart';
import 'contracts.dart';

class DeviceWakelockService implements IWakelockService {
  const DeviceWakelockService();

  @override
  Future<void> setEnabled(bool enabled) async {
    try {
      if (enabled) {
        await WakelockPlus.enable();
      } else {
        await WakelockPlus.disable();
      }
    } catch (_) {
      // Safe fallback on headless or desktop test hosts.
    }
  }
}

class DeviceHapticService implements IHapticService {
  const DeviceHapticService();

  @override
  void onSujudCounted() {
    HapticFeedback.lightImpact();
  }

  @override
  void onRakatCompleted() {
    HapticFeedback.mediumImpact();
  }

  @override
  void onPrayerCompleted() {
    HapticFeedback.heavyImpact();
  }

  @override
  void onUndo() {
    HapticFeedback.selectionClick();
  }
}

class DefaultPrayerTimeAdvisor implements IPrayerTimeAdvisor {
  const DefaultPrayerTimeAdvisor();

  @override
  PrayerSpec suggestPrayer(DateTime now) {
    final minutes = now.hour * 60 + now.minute;
    if (minutes >= 240 && minutes < 690) {
      return PrayerSpec.byId(PrayerPresetId.fajr);
    } else if (minutes >= 690 && minutes < 915) {
      return PrayerSpec.byId(PrayerPresetId.dhuhr);
    } else if (minutes >= 915 && minutes < 1075) {
      return PrayerSpec.byId(PrayerPresetId.asr);
    } else if (minutes >= 1075 && minutes < 1175) {
      return PrayerSpec.byId(PrayerPresetId.maghrib);
    } else {
      return PrayerSpec.byId(PrayerPresetId.isha);
    }
  }
}
