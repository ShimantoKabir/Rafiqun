import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prayer_models.dart';
import 'contracts.dart';

class PrayerStorageService
    implements IPrayerHistoryRepository, ISensorSettingsRepository {
  static const String _historyKey = 'salah_completed_history_v1';
  static const String _configKey = 'salah_sensor_config_v1';
  static const String _customRakatsKey = 'salah_custom_rakats_v1';
  static const String _languageKey = 'rafiqun_app_language_v1';

  @override
  Future<List<CompletedPrayerRecord>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_historyKey) ?? const [];
    final records = <CompletedPrayerRecord>[];
    for (final item in rawList) {
      try {
        final map = jsonDecode(item) as Map<String, dynamic>;
        records.add(CompletedPrayerRecord.fromJson(map));
      } catch (_) {}
    }
    return records;
  }

  @override
  Future<List<CompletedPrayerRecord>> addCompletedPrayer(
    PrayerSpec prayer, {
    DateTime? completedAt,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await loadHistory();
    final ts = completedAt ?? DateTime.now();
    final record = CompletedPrayerRecord(
      id: '${ts.microsecondsSinceEpoch}_${prayer.id.name}',
      prayerId: prayer.id,
      prayerName: prayer.name,
      rakats: prayer.rakats,
      completedAtIso: ts.toIso8601String(),
    );
    final updated = [record, ...existing].take(100).toList();
    await prefs.setStringList(
      _historyKey,
      updated.map((e) => jsonEncode(e.toJson())).toList(),
    );
    return updated;
  }

  @override
  Future<List<CompletedPrayerRecord>> deleteCompletedPrayer(
    String recordId,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await loadHistory();
    final updated = existing.where((item) => item.id != recordId).toList();
    await prefs.setStringList(
      _historyKey,
      updated.map((e) => jsonEncode(e.toJson())).toList(),
    );
    return updated;
  }

  @override
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  @override
  Future<SensorConfig> loadSensorConfig() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_configKey);
    if (raw == null) return const SensorConfig();
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final sensName =
          map['sensitivity'] as String? ?? SensorSensitivity.balanced.name;
      final sens = SensorSensitivity.values.firstWhere(
        (s) => s.name == sensName,
        orElse: () => SensorSensitivity.balanced,
      );
      return SensorConfig(
        useProximity: map['useProximity'] as bool? ?? true,
        useLight: map['useLight'] as bool? ?? true,
        useCamera: map['useCamera'] as bool? ?? true,
        tapFallbackEnabled: map['tapFallbackEnabled'] as bool? ?? true,
        hapticsEnabled: map['hapticsEnabled'] as bool? ?? true,
        keepScreenAwake: map['keepScreenAwake'] as bool? ?? true,
        lowGlareMode: map['lowGlareMode'] as bool? ?? true,
        sensitivity: sens,
      );
    } catch (_) {
      return const SensorConfig();
    }
  }

  @override
  Future<void> saveSensorConfig(SensorConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _configKey,
      jsonEncode({
        'useProximity': config.useProximity,
        'useLight': config.useLight,
        'useCamera': config.useCamera,
        'tapFallbackEnabled': config.tapFallbackEnabled,
        'hapticsEnabled': config.hapticsEnabled,
        'keepScreenAwake': config.keepScreenAwake,
        'lowGlareMode': config.lowGlareMode,
        'sensitivity': config.sensitivity.name,
      }),
    );
  }

  @override
  Future<int> loadCustomRakats() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getInt(_customRakatsKey) ?? 2).clamp(1, 20);
  }

  @override
  Future<void> saveCustomRakats(int rakats) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_customRakatsKey, rakats.clamp(1, 20));
  }

  @override
  Future<AppLanguage> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_languageKey);
    if (raw == AppLanguage.english.name) {
      return AppLanguage.english;
    }
    return AppLanguage.bangla;
  }

  @override
  Future<void> saveLanguage(AppLanguage language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.name);
  }
}
