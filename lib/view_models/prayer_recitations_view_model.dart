import 'package:flutter/foundation.dart';

import '../data/prayer_recitations_data.dart';
import '../models/prayer_models.dart';
import '../models/prayer_recitation_models.dart';

class PrayerRecitationsViewModel extends ChangeNotifier {
  RecitationFilter _selectedFilter = RecitationFilter.all;

  RecitationFilter get selectedFilter => _selectedFilter;

  void setFilter(RecitationFilter filter) {
    if (_selectedFilter == filter) return;
    _selectedFilter = filter;
    notifyListeners();
  }

  List<PrayerRecitationItem> get filteredItems {
    switch (_selectedFilter) {
      case RecitationFilter.all:
        return PrayerRecitationsData.all;
      case RecitationFilter.duas:
        return PrayerRecitationsData.all
            .where((item) => item.kind == RecitationKind.dua)
            .toList(growable: false);
      case RecitationFilter.surahs:
        return PrayerRecitationsData.all
            .where((item) => item.kind == RecitationKind.surah)
            .toList(growable: false);
    }
  }

  String pageTitle(AppLanguage lang) => lang == AppLanguage.bangla
      ? 'নামাজের সূরা ও দোয়াসমূহ'
      : 'Prayer Surahs & Duas';

  String pageSubtitle(AppLanguage lang) => lang == AppLanguage.bangla
      ? 'সালাতে বারবার পঠিত সূরা, তাসবীহ ও দোয়ার আরবি, উচ্চারণ ও বাংলা অর্থ'
      : 'Repetitive Surahs, Tasbihs & Duas recited in Salah with Bangla meaning';

  String toggleLanguageLabel(AppLanguage lang) =>
      lang == AppLanguage.bangla ? 'EN' : 'বাংলা';

  static String _toBanglaDigits(int value) {
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return value
        .toString()
        .split('')
        .map((ch) => bnDigits[int.parse(ch)])
        .join();
  }

  String filterLabel(RecitationFilter filter, AppLanguage lang) {
    final isBn = lang == AppLanguage.bangla;
    final totalCount = PrayerRecitationsData.all.length;
    switch (filter) {
      case RecitationFilter.all:
        return isBn
            ? 'সব (${_toBanglaDigits(totalCount)})'
            : 'All ($totalCount)';
      case RecitationFilter.duas:
        return isBn ? 'নামাজের দোয়া ও তাসবীহ' : 'Duas & Tasbih';
      case RecitationFilter.surahs:
        return isBn ? 'ছোট সূরাসমূহ' : 'Surahs';
    }
  }
}
