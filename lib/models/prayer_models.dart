enum AppLanguage {
  english,
  bangla,
}

enum PrayerPresetId {
  fajr,
  dhuhr,
  asr,
  maghrib,
  isha,
  sunnah2,
  sunnah4,
  witr3,
  witr1,
  tahajjud2,
  nafl2,
  tarawih2,
  custom,
}

class PrayerSpec {
  const PrayerSpec({
    required this.id,
    required this.name,
    required this.arabicName,
    required this.rakats,
    required this.isDailyFard,
    required this.subtitle,
  });

  final PrayerPresetId id;
  final String name;
  final String arabicName;
  final int rakats;
  final bool isDailyFard;
  final String subtitle;

  int get totalSujuds => rakats * 2;

  PrayerSpec copyWithRakats(int newRakats) {
    final clamped = newRakats.clamp(1, 20);
    return PrayerSpec(
      id: id,
      name: name,
      arabicName: arabicName,
      rakats: clamped,
      isDailyFard: isDailyFard,
      subtitle: '$clamped Rakat • ${clamped * 2} Sujud',
    );
  }

  static const List<PrayerSpec> dailyFive = [
    PrayerSpec(
      id: PrayerPresetId.fajr,
      name: 'Fajr',
      arabicName: 'الفجر',
      rakats: 2,
      isDailyFard: true,
      subtitle: 'Dawn • 2 Fard',
    ),
    PrayerSpec(
      id: PrayerPresetId.dhuhr,
      name: 'Dhuhr',
      arabicName: 'الظهر',
      rakats: 4,
      isDailyFard: true,
      subtitle: 'Noon • 4 Fard',
    ),
    PrayerSpec(
      id: PrayerPresetId.asr,
      name: 'Asr',
      arabicName: 'العصر',
      rakats: 4,
      isDailyFard: true,
      subtitle: 'Afternoon • 4 Fard',
    ),
    PrayerSpec(
      id: PrayerPresetId.maghrib,
      name: 'Maghrib',
      arabicName: 'المغرب',
      rakats: 3,
      isDailyFard: true,
      subtitle: 'Sunset • 3 Fard',
    ),
    PrayerSpec(
      id: PrayerPresetId.isha,
      name: 'Isha',
      arabicName: 'العشاء',
      rakats: 4,
      isDailyFard: true,
      subtitle: 'Night • 4 Fard',
    ),
  ];

  static const List<PrayerSpec> extraPrayers = [
    PrayerSpec(
      id: PrayerPresetId.sunnah2,
      name: 'Sunnah',
      arabicName: 'السنة',
      rakats: 2,
      isDailyFard: false,
      subtitle: '2 Rakat • 4 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.sunnah4,
      name: 'Sunnah',
      arabicName: 'السنة',
      rakats: 4,
      isDailyFard: false,
      subtitle: '4 Rakat • 8 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.witr3,
      name: 'Witr',
      arabicName: 'الوتر',
      rakats: 3,
      isDailyFard: false,
      subtitle: '3 Rakat • 6 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.witr1,
      name: 'Witr',
      arabicName: 'الوتر',
      rakats: 1,
      isDailyFard: false,
      subtitle: '1 Rakat • 2 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.tahajjud2,
      name: 'Tahajjud',
      arabicName: 'التهجد',
      rakats: 2,
      isDailyFard: false,
      subtitle: '2 Rakat • 4 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.nafl2,
      name: 'Nafl',
      arabicName: 'النفل',
      rakats: 2,
      isDailyFard: false,
      subtitle: '2 Rakat • 4 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.tarawih2,
      name: 'Tarawih',
      arabicName: 'التراويح',
      rakats: 2,
      isDailyFard: false,
      subtitle: '2 Rakat • 4 Sujud',
    ),
    PrayerSpec(
      id: PrayerPresetId.custom,
      name: 'Custom',
      arabicName: 'مخصص',
      rakats: 2,
      isDailyFard: false,
      subtitle: 'Custom Rakat',
    ),
  ];

  static PrayerSpec byId(PrayerPresetId id, {int customRakats = 2}) {
    for (final p in [...dailyFive, ...extraPrayers]) {
      if (p.id == id) {
        return id == PrayerPresetId.custom ? p.copyWithRakats(customRakats) : p;
      }
    }
    return dailyFive.first;
  }
}

enum SalahPostureHint {
  standingOrRuku,
  sitBetweenSujud,
  sitFirstTashahhud,
  standNextRakat,
  finalTashahhudComplete,
}

enum SujudTriggerSource {
  sensorFusion,
  proximitySensor,
  lightAndCamera,
  screenTap,
  manualButton,
}

class PrayerSessionState {
  const PrayerSessionState({
    required this.prayer,
    required this.completedSujuds,
    this.lastTriggerSource,
    this.lastSujudAt,
  });

  factory PrayerSessionState.initial(PrayerSpec prayer) {
    return PrayerSessionState(
      prayer: prayer,
      completedSujuds: 0,
    );
  }

  final PrayerSpec prayer;
  final int completedSujuds;
  final SujudTriggerSource? lastTriggerSource;
  final DateTime? lastSujudAt;

  int get totalRakats => prayer.rakats;
  int get totalSujuds => prayer.totalSujuds;

  bool get isComplete => completedSujuds >= totalSujuds;

  /// Number of full Rakats whose 2 Sujuds have been completed.
  int get completedRakats => (completedSujuds ~/ 2).clamp(0, totalRakats);

  /// Rakat countdown: starts at [totalRakats] and counts down to 0.
  int get rakatsRemaining => (totalRakats - completedRakats).clamp(0, totalRakats);

  /// Total Sujud countdown across the entire prayer: starts at [totalSujuds] and counts down to 0.
  int get totalSujudsRemaining =>
      (totalSujuds - completedSujuds).clamp(0, totalSujuds);

  /// Current active Rakat (1-based) while praying.
  int get currentRakat {
    if (isComplete) return totalRakats;
    return (completedRakats + 1).clamp(1, totalRakats);
  }

  /// Sujuds completed inside the current active Rakat (0 or 1; 2 when prayer finishes).
  int get sujudsDoneInCurrentRakat {
    if (isComplete) return 2;
    return completedSujuds % 2;
  }

  /// Sujud countdown within the current Rakat: 2 -> 1 -> 0 (when prayer completes).
  int get sujudsRemainingInCurrentRakat {
    if (isComplete) return 0;
    return 2 - (completedSujuds % 2);
  }

  /// True right after completing the 2nd Sujud of Rakat 2 in a 3+ Rakat prayer
  /// (or every 2nd Rakat in longer Nafl/Tarawih prayers before the final Rakat).
  bool get isSittingFirstTashahhud {
    if (isComplete || completedSujuds == 0) return false;
    if (completedSujuds.isOdd) return false;
    final justFinishedRakat = completedSujuds ~/ 2;
    return totalRakats >= 3 &&
        justFinishedRakat < totalRakats &&
        justFinishedRakat % 2 == 0;
  }

  /// True when the current active Rakat will end with a Tashahhud sitting.
  bool get currentRakatEndsWithTashahhud {
    if (isComplete) return true;
    return currentRakat == totalRakats ||
        (totalRakats >= 3 && currentRakat % 2 == 0);
  }

  SalahPostureHint get postureHint {
    if (isComplete) {
      return SalahPostureHint.finalTashahhudComplete;
    }
    if (completedSujuds == 0) {
      return SalahPostureHint.standingOrRuku;
    }
    if (completedSujuds.isOdd) {
      return SalahPostureHint.sitBetweenSujud;
    }
    if (isSittingFirstTashahhud) {
      return SalahPostureHint.sitFirstTashahhud;
    }
    return SalahPostureHint.standNextRakat;
  }

  String get guidanceTitle {
    switch (postureHint) {
      case SalahPostureHint.standingOrRuku:
        return 'Rakat $currentRakat of $totalRakats • Qiyam / Ruku';
      case SalahPostureHint.sitBetweenSujud:
        return 'Sit in Jalsa • 1 Sujud Left in Rakat $currentRakat';
      case SalahPostureHint.sitFirstTashahhud:
        return 'Sit for 1st Tashahhud (At-Tahiyyat)';
      case SalahPostureHint.standNextRakat:
        return 'Stand Up for Rakat $currentRakat of $totalRakats';
      case SalahPostureHint.finalTashahhudComplete:
        return 'Sit for Final Tashahhud & Tasleem';
    }
  }

  String get guidanceSubtitle {
    switch (postureHint) {
      case SalahPostureHint.standingOrRuku:
        return '2 Sujud remaining in this Rakat';
      case SalahPostureHint.sitBetweenSujud:
        return 'Rise briefly between Sujuds, then perform 2nd Sujud';
      case SalahPostureHint.sitFirstTashahhud:
        return 'Recite At-Tahiyyat after Rakat $completedRakats, then stand for Rakat $currentRakat';
      case SalahPostureHint.standNextRakat:
        return 'Rakat $completedRakats complete • 2 Sujud in Rakat $currentRakat';
      case SalahPostureHint.finalTashahhudComplete:
        return '${prayer.name} complete ($totalRakats Rakat • $totalSujuds Sujud)';
    }
  }

  double get progress =>
      totalSujuds == 0 ? 1.0 : (completedSujuds / totalSujuds).clamp(0.0, 1.0);

  PrayerSessionState recordSujud({
    required SujudTriggerSource source,
    DateTime? timestamp,
  }) {
    if (isComplete) return this;
    return PrayerSessionState(
      prayer: prayer,
      completedSujuds: (completedSujuds + 1).clamp(0, totalSujuds),
      lastTriggerSource: source,
      lastSujudAt: timestamp ?? DateTime.now(),
    );
  }

  PrayerSessionState undoLastSujud() {
    if (completedSujuds <= 0) return this;
    return PrayerSessionState(
      prayer: prayer,
      completedSujuds: completedSujuds - 1,
      lastTriggerSource: lastTriggerSource,
      lastSujudAt: lastSujudAt,
    );
  }

  PrayerSessionState reset() => PrayerSessionState.initial(prayer);
}

enum SensorSensitivity {
  conservative,
  balanced,
  sensitive,
}

class SensorConfig {
  const SensorConfig({
    this.useProximity = true,
    this.useLight = true,
    this.useCamera = true,
    this.tapFallbackEnabled = true,
    this.hapticsEnabled = true,
    this.keepScreenAwake = true,
    this.lowGlareMode = true,
    this.sensitivity = SensorSensitivity.balanced,
  });

  final bool useProximity;
  final bool useLight;
  final bool useCamera;
  final bool tapFallbackEnabled;
  final bool hapticsEnabled;
  final bool keepScreenAwake;
  final bool lowGlareMode;
  final SensorSensitivity sensitivity;

  SensorConfig copyWith({
    bool? useProximity,
    bool? useLight,
    bool? useCamera,
    bool? tapFallbackEnabled,
    bool? hapticsEnabled,
    bool? keepScreenAwake,
    bool? lowGlareMode,
    SensorSensitivity? sensitivity,
  }) {
    return SensorConfig(
      useProximity: useProximity ?? this.useProximity,
      useLight: useLight ?? this.useLight,
      useCamera: useCamera ?? this.useCamera,
      tapFallbackEnabled: tapFallbackEnabled ?? this.tapFallbackEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      keepScreenAwake: keepScreenAwake ?? this.keepScreenAwake,
      lowGlareMode: lowGlareMode ?? this.lowGlareMode,
      sensitivity: sensitivity ?? this.sensitivity,
    );
  }
}

class RawSensorSample {
  const RawSensorSample({
    required this.timestampMs,
    this.hasProximity = false,
    this.proximityEnabled = false,
    this.proximityNear = false,
    this.proximityDistanceCm = -1.0,
    this.proximityMaxRangeCm = 5.0,
    this.hasLight = false,
    this.lightEnabled = false,
    this.ambientLux = -1.0,
    this.hasCamera = false,
    this.cameraEnabled = false,
    this.cameraLuma = -1.0,
    this.cameraDarkRatio = 0.0,
    this.cameraBackend = 'none',
  });

  factory RawSensorSample.fromMap(Map<Object?, Object?> map) {
    double toDouble(Object? value, double fallback) {
      if (value is num) return value.toDouble();
      return fallback;
    }

    int toInt(Object? value, int fallback) {
      if (value is num) return value.toInt();
      return fallback;
    }

    return RawSensorSample(
      timestampMs:
          toInt(map['timestampMs'], DateTime.now().millisecondsSinceEpoch),
      hasProximity: map['hasProximity'] == true,
      proximityEnabled: map['proximityEnabled'] == true,
      proximityNear: map['proximityNear'] == true,
      proximityDistanceCm: toDouble(map['proximityDistanceCm'], -1.0),
      proximityMaxRangeCm: toDouble(map['proximityMaxRangeCm'], 5.0),
      hasLight: map['hasLight'] == true,
      lightEnabled: map['lightEnabled'] == true,
      ambientLux: toDouble(map['ambientLux'], -1.0),
      hasCamera: map['hasCamera'] == true,
      cameraEnabled: map['cameraEnabled'] == true,
      cameraLuma: toDouble(map['cameraLuma'], -1.0),
      cameraDarkRatio: toDouble(map['cameraDarkRatio'], 0.0),
      cameraBackend: (map['cameraBackend'] as String?) ?? 'none',
    );
  }

  final int timestampMs;
  final bool hasProximity;
  final bool proximityEnabled;
  final bool proximityNear;
  final double proximityDistanceCm;
  final double proximityMaxRangeCm;

  final bool hasLight;
  final bool lightEnabled;
  final double ambientLux;

  final bool hasCamera;
  final bool cameraEnabled;
  final double cameraLuma;
  final double cameraDarkRatio;
  final String cameraBackend;
}

class CompletedPrayerRecord {
  const CompletedPrayerRecord({
    required this.id,
    required this.prayerId,
    required this.prayerName,
    required this.rakats,
    required this.completedAtIso,
  });

  factory CompletedPrayerRecord.fromJson(Map<String, dynamic> json) {
    final idName = json['prayerId'] as String? ?? PrayerPresetId.fajr.name;
    final matchedId = PrayerPresetId.values.firstWhere(
      (e) => e.name == idName,
      orElse: () => PrayerPresetId.custom,
    );
    final completedIso =
        json['completedAtIso'] as String? ?? DateTime.now().toIso8601String();
    final recordId =
        json['id'] as String? ?? '${matchedId.name}_$completedIso';
    return CompletedPrayerRecord(
      id: recordId,
      prayerId: matchedId,
      prayerName: json['prayerName'] as String? ?? 'Salah',
      rakats: (json['rakats'] as num?)?.toInt() ?? 2,
      completedAtIso: completedIso,
    );
  }

  final String id;
  final PrayerPresetId prayerId;
  final String prayerName;
  final int rakats;
  final String completedAtIso;

  DateTime get completedAt =>
      DateTime.tryParse(completedAtIso) ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'prayerId': prayerId.name,
        'prayerName': prayerName,
        'rakats': rakats,
        'completedAtIso': completedAtIso,
      };
}
