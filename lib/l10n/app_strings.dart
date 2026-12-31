import '../data/ekamot_data.dart';
import '../models/prayer_models.dart';

class EkamotLine {
  const EkamotLine({
    required this.arabic,
    required this.repeatBadge,
    required this.pronunciation,
    required this.meaning,
  });

  final String arabic;
  final String repeatBadge;
  final String pronunciation;
  final String meaning;
}

class AppStrings {
  const AppStrings(this.language);

  final AppLanguage language;

  bool get isBangla => language == AppLanguage.bangla;

  String get appSubtitle => isBangla
      ? '৩-সেন্সর রাকাত ও সিজদাহ গণনাকারী'
      : '3-Sensor Rakat & Sujud Countdown';

  String get logButton => isBangla ? 'লগ' : 'Log';
  String get settingsTitle => isBangla ? 'সেটিংস' : 'Settings';

  String prayerName(PrayerPresetId id, {String? fallback}) {
    if (!isBangla) {
      return fallback ?? PrayerSpec.byId(id).name;
    }
    switch (id) {
      case PrayerPresetId.fajr:
        return 'ফজর';
      case PrayerPresetId.dhuhr:
        return 'যোহর';
      case PrayerPresetId.asr:
        return 'আসর';
      case PrayerPresetId.maghrib:
        return 'মাগরিব';
      case PrayerPresetId.isha:
        return 'এশা';
      case PrayerPresetId.sunnah2:
      case PrayerPresetId.sunnah4:
        return 'সুন্নাহ';
      case PrayerPresetId.witr3:
      case PrayerPresetId.witr1:
        return 'বিতর';
      case PrayerPresetId.tahajjud2:
        return 'তাহাজ্জুদ';
      case PrayerPresetId.nafl2:
        return 'নফল';
      case PrayerPresetId.tarawih2:
        return 'তারাবীহ';
      case PrayerPresetId.custom:
        return 'কাস্টম';
    }
  }

  String rakatSujudSummary(int rakats, int sujuds) => isBangla
      ? '$rakats রাকাত • $sujuds সিজদাহ'
      : '$rakats Rakat • $sujuds Sujud';

  String startPrayerLabel(PrayerSpec prayer) {
    final pName = prayerName(prayer.id, fallback: prayer.name);
    return isBangla
        ? '$pName শুরু করুন (${prayer.rakats} রাকাত • ${prayer.totalSujuds} সিজদাহ)'
        : 'Start $pName (${prayer.rakats} Rakat • ${prayer.totalSujuds} Sujud)';
  }

  // Daily 5 Fard Tracker
  String get dailyTrackerTitle =>
      isBangla ? 'দৈনিক ৫ ওয়াক্ত ফরজ ট্র্যাকার' : 'Daily 5 Fard Tracker';

  String get dailyTrackerSubtitle => isBangla
      ? 'হাত ছাড়াই গণনার জন্য ফোনটি জায়নামাজের ঠিক মাঝখানে রাখুন।'
      : 'Place phone flat in the center of your mat for hands-free countdown.';

  // Home Sensor Permission & High Sensitivity Banner
  String sensorBannerTitle({
    required bool needsAnySensor,
    required bool needsHighSensitivity,
  }) {
    if (needsAnySensor && needsHighSensitivity) {
      return isBangla
          ? 'সেন্সর অনুমতি ও উচ্চ সংবেদনশীলতা চালু করুন'
          : 'Enable Sensor Permissions & High Sensitivity';
    }
    if (needsAnySensor) {
      return isBangla
          ? 'বাকি সেন্সর অনুমতি চালু করুন'
          : 'Enable Remaining Sensor Permissions';
    }
    return isBangla
        ? 'উচ্চ সংবেদনশীলতা (High) চালু করুন'
        : 'Enable High Sensor Sensitivity';
  }

  String get sensorBannerSubtitle => isBangla
      ? 'সঠিক রাকাত ও সিজদাহ গণনার জন্য নিচের বাকি সেটিংসগুলো চালু করুন:'
      : 'Complete the remaining setup below for accurate hands-free counting:';

  String get missingProximityLabel => isBangla
      ? 'প্রক্সিমিটি সেন্সর চালু করুন'
      : 'Proximity Sensor';

  String get missingLightLabel => isBangla
      ? 'অ্যাম্বিয়েন্ট লাইট সেন্সর চালু করুন'
      : 'Ambient Light Sensor';

  String missingCameraLabel({required bool onlyOsPermissionNeeded}) {
    if (onlyOsPermissionNeeded) {
      return isBangla
          ? 'ফ্রন্ট ক্যামেরার অনুমতি দিন'
          : 'Front Camera Permission';
    }
    return isBangla
        ? 'ফ্রন্ট ক্যামেরা সেন্সর ও অনুমতি চালু করুন'
        : 'Front Camera Sensor & Permission';
  }

  String get missingHighSensitivityLabel => isBangla
      ? 'সংবেদনশীলতা: উচ্চ (High) নির্বাচন করুন'
      : 'High Sensitivity Profile';

  String get sensorBannerCtaLabel =>
      isBangla ? 'সেটিংসে গিয়ে চালু করুন' : 'Go to Settings';

  // Room-Light Accuracy Warning
  String get lightWarningTitle => isBangla
      ? 'সঠিক গণনার জন্য ঘরের লাইট চালু রাখুন'
      : 'Turn On Room Light for Better Accuracy';

  String get lightWarningBody => isBangla
      ? 'নামাজের সময় ঘরের আলো চালু রাখুন যাতে লাইট ও ফ্রন্ট ক্যামেরা সেন্সর সিজদার ছায়া সঠিকভাবে শনাক্ত করতে পারে।'
      : 'Please keep your room light turned ON while praying so the Light & Front Camera sensors can detect Sujud shadows accurately.';

  String activeLightWarning({required bool isLow, required double lux}) {
    if (isLow) {
      return isBangla
          ? 'আলো কম (${lux.toStringAsFixed(0)} lx) — সঠিক গণনার জন্য ঘরের লাইট চালু করুন'
          : 'Low light (${lux.toStringAsFixed(0)} lx) — Turn ON room light for better accuracy & counting';
    }
    return isBangla
        ? 'সঠিক সেন্সর গণনার জন্য ঘরের লাইট চালু রাখুন'
        : 'Turn ON your room light for better sensor accuracy & counting';
  }

  // Prayer Selection & Mat Placement
  String get choosePrayerTitle =>
      isBangla ? 'সালাত নির্বাচন করুন' : 'Choose Prayer';

  String get customRakatCountLabel =>
      isBangla ? 'কাস্টম রাকাত সংখ্যা' : 'Custom Rakat Count';

  String get matPlacementTitle =>
      isBangla ? 'জায়নামাজে ফোনের অবস্থান' : 'Prayer Mat Placement';

  String get prayerRecitationsCardTitle => isBangla
      ? 'নামাজের সূরা ও দোয়াসমূহ (বাংলা অর্থসহ)'
      : 'Prayer Surahs & Duas (Bangla Meaning)';

  String get prayerRecitationsCardSubtitle => isBangla
      ? 'ছানা, সূরা ফাতিহা, ছোট সূরা, রুকু-সিজদার তাসবীহ, তাশাহহুদ, দরূদ ও দোয়া'
      : 'Sana, Al-Fatihah, short Surahs, Ruku/Sujud Tasbih, Tashahhud, Durood & Duas';

  String get islamicRulingCardTitle => isBangla
      ? 'শারঈ বিধান ও নামাজের নির্দেশনা'
      : 'Islamic Ruling & Shariah Guidelines';

  String get islamicRulingCardSubtitle => isBangla
      ? 'কুরআন, সহীহ হাদীস ও ফিকহের দলীলসহ অ্যাপ ব্যবহারের মাসআলা'
      : 'Permissibility, 5 conditions & authentic Qur’an/Hadith/Fiqh references';

  String get matHeadLabel =>
      isBangla ? 'মাথার স্থান (উপরে)' : 'Head Zone (Top)';
  String get matHeadDetail => isBangla
      ? 'কপাল সরাসরি জায়নামাজে থাকবে'
      : 'Forehead rests directly on the prayer mat';

  String get matPhoneLabel =>
      isBangla ? 'ফোন (মাঝখানে)' : 'Phone (Center)';
  String get matPhoneDetail => isBangla
      ? 'সিজদায় বুকের নিচে স্ক্রিন উপরের দিকে রাখুন'
      : 'Face-up under your chest canopy in Sujud';

  String get matFeetLabel =>
      isBangla ? 'পায়ের স্থান (নিচে)' : 'Feet (Bottom)';
  String get matFeetDetail => isBangla
      ? 'স্বাভাবিকভাবে দাঁড়ান; সহজেই স্ক্রিনে দেখুন'
      : 'Stand normally; glance down effortlessly';

  // Settings Screen
  String get languageSectionTitle =>
      isBangla ? 'অ্যাপের ভাষা (Language)' : 'App Language (ভাষা)';

  String get languageSectionSubtitle => isBangla
      ? 'ইংরেজি অথবা বাংলা ভাষা নির্বাচন করুন'
      : 'Switch app interface between English and Bangla';

  String get sensorEngineTitle =>
      isBangla ? '৩-সেন্সর ফিউশন ইঞ্জিন' : '3-Sensor Fusion Engine';

  String get sensorEngineSubtitle => isBangla
      ? 'প্রক্সিমিটি, লাইট ও ক্যামেরা সেন্সরের সমন্বয়ে সিজদাহ শনাক্তকরণ'
      : 'Fuses Proximity, Light & CameraX/2 canopy detection';

  String get proximityTitle => isBangla
      ? 'প্রক্সিমিটি সেন্সর (TYPE_PROXIMITY)'
      : 'Proximity (TYPE_PROXIMITY)';

  String proximitySubtitle({
    required bool isNative,
    required bool hasProximity,
    required double maxRange,
  }) {
    if (!isNative) {
      return isBangla
          ? 'কাছাকাছি বুকের অবস্থান শনাক্তকরণ (<৫ সেমি)'
          : 'Near-field chest detection (<5 cm)';
    }
    if (hasProximity) {
      return isBangla
          ? 'সক্রিয় (~${maxRange.toStringAsFixed(0)} সেমি সীমা)'
          : 'Active (~${maxRange.toStringAsFixed(0)} cm threshold)';
    }
    return isBangla ? 'এই ফোনে পাওয়া যায়নি' : 'Not reported on this device';
  }

  String get ambientLightTitle => isBangla
      ? 'অ্যাম্বিয়েন্ট লাইট (TYPE_LIGHT)'
      : 'Ambient Light (TYPE_LIGHT)';

  String ambientLightSubtitle({
    required bool isNative,
    required bool hasLight,
  }) {
    if (!isNative) {
      return isBangla
          ? 'সিজদায় আলোর ছায়া পরিবর্তন (১০–২৫ সেমি)'
          : 'Torso canopy lux drop (10–25 cm)';
    }
    return hasLight
        ? (isBangla
            ? 'ঘরের আলোর সাপেক্ষে ছায়া শনাক্তকরণ'
            : 'Adaptive room lux shadow drop')
        : (isBangla ? 'এই ফোনে পাওয়া যায়নি' : 'Not reported on this device');
  }

  String get frontCameraTitle => isBangla
      ? 'ফ্রন্ট ক্যামেরা (CameraX / Camera2)'
      : 'Front Camera (CameraX / Camera2)';

  String frontCameraSubtitle({required bool needsPermission}) {
    if (needsPermission) {
      return isBangla
          ? 'আলো বিশ্লেষণের জন্য ক্যামেরার অনুমতি প্রয়োজন'
          : 'Permission needed for Y-luma analysis';
    }
    return isBangla
        ? 'শুধু মেমোরিতে আলো বিশ্লেষণ (কোনো ছবি সংরক্ষিত হয় না)'
        : 'In-memory Y-luma & coverage (never saved)';
  }

  String get allowCameraAccess => isBangla
      ? 'ক্যামেরা সেন্সরের অনুমতি দিন'
      : 'Allow Camera Sensor Access';

  String get sensitivityProfileTitle =>
      isBangla ? 'সেন্সর সংবেদনশীলতা' : 'Sensitivity Profile';

  String get sensitivityStrict => isBangla ? 'কঠোর' : 'Strict';
  String get sensitivityBalanced => isBangla ? 'ভারসাম্য' : 'Balanced';
  String get sensitivityHigh => isBangla ? 'উচ্চ' : 'High';

  String get controlsDisplayTitle =>
      isBangla ? 'নিয়ন্ত্রণ ও ডিসপ্লে' : 'Controls & Display';

  String get touchFallbackTitle =>
      isBangla ? 'টাচ ফলব্যাক' : 'Touch Fallback';
  String get touchFallbackSubtitle => isBangla
      ? 'প্রয়োজনে রাকাত বৃত্তে ট্যাপ করে সিজদাহ গণনা করুন'
      : 'Tap countdown dial manually if needed';

  String get hapticsTitle =>
      isBangla ? 'ভাইব্রেশন ফিডব্যাক' : 'Vibration Feedback';
  String get hapticsSubtitle => isBangla
      ? 'সিজদাহ ও রাকাত সম্পন্ন হলে মৃদু ভাইব্রেশন'
      : 'Subtle haptic pulse when Sujud or Rakat completes';

  String get wakeLockTitle => isBangla
      ? 'স্ক্রিন চালু রাখা ও লো-গ্লেয়ার মোড'
      : 'Wake-Lock & OLED Low-Glare';
  String get wakeLockSubtitle => isBangla
      ? 'নামাজের সময় মৃদু অন্ধকার কন্ট্রাস্টে স্ক্রিন চালু রাখে'
      : 'Keeps screen awake with soft dark contrast';

  // Active Prayer Screen
  String get exitPrayerTooltip => isBangla ? 'সালাত থেকে বের হন' : 'Exit Prayer';
  String get calibratingText => isBangla
      ? 'সেন্সর ক্যালিব্রেট হচ্ছে...'
      : 'Calibrating open-mat baseline...';
  String get calibrateButton => isBangla ? 'ক্যালিব্রেট' : 'Calibrate';

  String get sujudInRakatHeader =>
      isBangla ? 'রাকাতে সিজদাহ' : 'SUJUD IN RAKAT';
  String get totalSujudHeader =>
      isBangla ? 'মোট সিজদাহ' : 'TOTAL SUJUD';
  String get rakatRemainingHeader =>
      isBangla ? 'রাকাত বাকি' : 'RAKAT REMAINING';
  String get prayerCompleteHeader =>
      isBangla ? 'সালাত সম্পন্ন' : 'PRAYER COMPLETE';

  String rakatProgressPill({
    required bool isComplete,
    required int currentRakat,
    required int totalRakats,
  }) {
    if (isComplete) {
      return isBangla
          ? 'সম্পন্ন ($totalRakats/$totalRakats)'
          : 'Done ($totalRakats/$totalRakats)';
    }
    return isBangla
        ? 'রাকাত $currentRakat / $totalRakats'
        : 'Rakat $currentRakat of $totalRakats';
  }

  String dialFooterHint({
    required bool isComplete,
    required bool tapFallbackEnabled,
  }) {
    if (isComplete) {
      return isBangla
          ? 'আল্লাহ আপনার সালাত কবুল করুন • নিচে সম্পন্ন ট্যাপ করুন'
          : 'May Allah accept your Salah • Tap Finish below';
    }
    if (tapFallbackEnabled) {
      return isBangla
          ? '৩-সেন্সর সক্রিয় • ম্যানুয়াল গণনার জন্য বৃত্তে ট্যাপ করুন'
          : '3-sensor canopy active • Tap dial as manual fallback';
    }
    return isBangla
        ? '৩-সেন্সর সক্রিয় (টাচ ফলব্যাক বন্ধ)'
        : '3-sensor canopy active (touch fallback locked)';
  }

  String postureTitle(PrayerSessionState session) {
    if (!isBangla) return session.guidanceTitle;
    switch (session.postureHint) {
      case SalahPostureHint.standingOrRuku:
        return 'রাকাত ${session.currentRakat}/${session.totalRakats} • কিয়াম / রুকু';
      case SalahPostureHint.sitBetweenSujud:
        return 'জলসায় বসুন • এই রাকাতে ১টি সিজদাহ বাকি';
      case SalahPostureHint.sitFirstTashahhud:
        return 'প্রথম বৈঠক (আত্তাহিয়্যাতু) পড়ার জন্য বসুন';
      case SalahPostureHint.standNextRakat:
        return 'পরবর্তী রাকাত (${session.currentRakat}/${session.totalRakats})-এর জন্য দাঁড়ান';
      case SalahPostureHint.finalTashahhudComplete:
        return 'শেষ বৈঠক (তাশাহহুদ) ও সালাম ফিরান';
    }
  }

  String postureSubtitle(PrayerSessionState session) {
    if (!isBangla) return session.guidanceSubtitle;
    final pName =
        prayerName(session.prayer.id, fallback: session.prayer.name);
    switch (session.postureHint) {
      case SalahPostureHint.standingOrRuku:
        return 'এই রাকাতে ২টি সিজদাহ বাকি আছে';
      case SalahPostureHint.sitBetweenSujud:
        return 'দুই সিজদার মাঝে বসুন, এরপর ২য় সিজদাহ করুন';
      case SalahPostureHint.sitFirstTashahhud:
        return '${session.completedRakats} রাকাত শেষ • তাশাহহুদ পড়ে ${session.currentRakat}য় রাকাতের জন্য দাঁড়ান';
      case SalahPostureHint.standNextRakat:
        return '${session.completedRakats} রাকাত সম্পন্ন • রাকাত ${session.currentRakat}-এ ২টি সিজদাহ বাকি';
      case SalahPostureHint.finalTashahhudComplete:
        return '$pName সম্পন্ন (${session.totalRakats} রাকাত • ${session.totalSujuds} সিজদাহ)';
    }
  }

  // Ekamot Text Card & Popup
  String get ekamotCardTitle =>
      isBangla ? 'ইকামত (Ekamot) • إقامة' : 'Ekamot (Iqamah) • إقامة';

  String get ekamotCardSubtitle => isBangla
      ? 'ইকামতের আরবি, উচ্চারণ ও অর্থ দেখতে ট্যাপ করুন'
      : 'Tap to read full Ekamot text & pronunciation';

  String get viewEkamotButton => isBangla ? 'ইকামত দেখুন' : 'View Ekamot';
  String get ekamotPopupTitle =>
      isBangla ? 'ইকামত (ইকামতে সালাত)' : 'Ekamot (Iqamah Text)';
  String get ekamotPopupSubtitle => isBangla
      ? 'ফরজ নামাজ শুরুর পূর্বে পঠিত ইকামত'
      : 'Recited right before beginning the Fard Salah';
  String get closeButton => isBangla ? 'বন্ধ করুন' : 'Close';

  List<EkamotLine> get ekamotLines => EkamotData.linesFor(language);

  String get undoButton => isBangla ? 'আনডু' : 'Undo';
  String get plusOneSujudButton => isBangla ? '+১ সিজদাহ' : '+1 Sujud';
  String get finishButton => isBangla ? 'সম্পন্ন' : 'Finish';
  String get resetPrayerTooltip => isBangla ? 'সালাত রিসেট করুন' : 'Reset Prayer';

  // History Sheet
  String get historySheetTitle =>
      isBangla ? 'সম্পন্ন সালাতের তালিকা' : 'Completed Prayers Log';
  String get clearAllButton => isBangla ? 'সব মুছুন' : 'Clear All';
  String get deleteLogTooltip => isBangla ? 'মুছে ফেলুন' : 'Delete log';
  String get emptyHistoryText => isBangla
      ? 'এখনও কোনো সম্পন্ন সালাত সংরক্ষিত হয়নি।\nসালাত শেষ করলে তা স্বয়ংক্রিয়ভাবে যুক্ত হবে।'
      : 'No completed prayers recorded yet.\nFinish a prayer session to log it automatically.';
}
