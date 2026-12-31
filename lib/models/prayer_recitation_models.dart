enum RecitationKind {
  dua,
  surah,
}

enum RecitationFilter {
  all,
  duas,
  surahs,
}

class PrayerRecitationItem {
  const PrayerRecitationItem({
    required this.id,
    required this.kind,
    required this.titleBn,
    required this.titleEn,
    required this.whenRecitedBn,
    required this.whenRecitedEn,
    required this.arabic,
    required this.pronunciationBn,
    required this.transliterationEn,
    required this.banglaMeaning,
    required this.englishMeaning,
  });

  final String id;
  final RecitationKind kind;
  final String titleBn;
  final String titleEn;
  final String whenRecitedBn;
  final String whenRecitedEn;
  final String arabic;
  final String pronunciationBn;
  final String transliterationEn;
  final String banglaMeaning;
  final String englishMeaning;
}
