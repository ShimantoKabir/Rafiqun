import '../l10n/app_strings.dart';
import '../models/prayer_models.dart';

class EkamotData {
  const EkamotData._();

  static List<EkamotLine> linesFor(AppLanguage language) {
    return language == AppLanguage.bangla ? _banglaLines : _englishLines;
  }

  static const List<EkamotLine> _banglaLines = [
    EkamotLine(
      arabic: 'اللَّهُ أَكْبَرُ، اللَّهُ أَكْبَرُ',
      repeatBadge: '২ বার (মোট ৪ তাকবীর)',
      pronunciation: 'আল্লাহু আকবার, আল্লাহু আকবার',
      meaning: 'আল্লাহ সর্বশ্রেষ্ঠ, আল্লাহ সর্বশ্রেষ্ঠ।',
    ),
    EkamotLine(
      arabic: 'أَشْهَدُ أَنْ لَا إِلٰهَ إِلَّا اللَّهُ',
      repeatBadge: '২ বার',
      pronunciation: 'আশহাদু আল লা ইলাহা ইল্লাল্লাহ',
      meaning: 'আমি সাক্ষ্য দিচ্ছি যে, আল্লাহ ছাড়া কোনো উপাস্য নেই।',
    ),
    EkamotLine(
      arabic: 'أَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ اللَّهِ',
      repeatBadge: '২ বার',
      pronunciation: 'আশহাদু আন্না মুহাম্মাদার রাসূলুল্লাহ',
      meaning: 'আমি সাক্ষ্য দিচ্ছি যে, মুহাম্মাদ (সা.) আল্লাহর রাসূল।',
    ),
    EkamotLine(
      arabic: 'حَيَّ عَلَى الصَّلَاةِ',
      repeatBadge: '২ বার',
      pronunciation: 'হাইয়্যা আলাস সালাহ',
      meaning: 'সালাতের দিকে এসো।',
    ),
    EkamotLine(
      arabic: 'حَيَّ عَلَى الْفَلَاحِ',
      repeatBadge: '২ বার',
      pronunciation: 'হাইয়্যা আলাল ফালাহ',
      meaning: 'কল্যাণের দিকে এসো।',
    ),
    EkamotLine(
      arabic: 'قَدْ قَامَتِ الصَّلَاةُ، قَدْ قَامَتِ الصَّلَاةُ',
      repeatBadge: '১ জোড়া (২ বার)',
      pronunciation: 'ক্বাদ ক্বামাতিস সালাহ, ক্বাদ ক্বামাতিস সালাহ',
      meaning: 'নিশ্চয়ই সালাত দাঁড়িয়ে গেছে, নিশ্চয়ই সালাত দাঁড়িয়ে গেছে।',
    ),
    EkamotLine(
      arabic: 'اللَّهُ أَكْبَرُ، اللَّهُ أَكْبَرُ',
      repeatBadge: '১ জোড়া (২ তাকবীর)',
      pronunciation: 'আল্লাহু আকবার, আল্লাহু আকবার',
      meaning: 'আল্লাহ সর্বশ্রেষ্ঠ, আল্লাহ সর্বশ্রেষ্ঠ।',
    ),
    EkamotLine(
      arabic: 'لَا إِلٰهَ إِلَّا اللَّهُ',
      repeatBadge: '১ বার',
      pronunciation: 'লা ইলাহা ইল্লাল্লাহ',
      meaning: 'আল্লাহ ছাড়া কোনো উপাস্য নেই।',
    ),
  ];

  static const List<EkamotLine> _englishLines = [
    EkamotLine(
      arabic: 'اللَّهُ أَكْبَرُ، اللَّهُ أَكْبَرُ',
      repeatBadge: '2× (4 Takbīrs)',
      pronunciation: 'Allāhu Akbar, Allāhu Akbar',
      meaning: 'Allah is the Greatest, Allah is the Greatest.',
    ),
    EkamotLine(
      arabic: 'أَشْهَدُ أَنْ لَا إِلٰهَ إِلَّا اللَّهُ',
      repeatBadge: '2×',
      pronunciation: 'Ashhadu allā ilāha illallāh',
      meaning:
          'I bear witness that there is no deity worthy of worship except Allah.',
    ),
    EkamotLine(
      arabic: 'أَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ اللَّهِ',
      repeatBadge: '2×',
      pronunciation: 'Ashhadu anna Muḥammadar Rasūlullāh',
      meaning: 'I bear witness that Muhammad is the Messenger of Allah.',
    ),
    EkamotLine(
      arabic: 'حَيَّ عَلَى الصَّلَاةِ',
      repeatBadge: '2×',
      pronunciation: 'Ḥayya ‘alas-Ṣalāh',
      meaning: 'Come to prayer.',
    ),
    EkamotLine(
      arabic: 'حَيَّ عَلَى الْفَلَاحِ',
      repeatBadge: '2×',
      pronunciation: 'Ḥayya ‘alal-Falāḥ',
      meaning: 'Come to success.',
    ),
    EkamotLine(
      arabic: 'قَدْ قَامَتِ الصَّلَاةُ، قَدْ قَامَتِ الصَّلَاةُ',
      repeatBadge: '2×',
      pronunciation: 'Qad qāmatis-Ṣalāh, Qad qāmatis-Ṣalāh',
      meaning:
          'Indeed, the prayer is established; indeed, the prayer is established.',
    ),
    EkamotLine(
      arabic: 'اللَّهُ أَكْبَرُ، اللَّهُ أَكْبَرُ',
      repeatBadge: '1× pair',
      pronunciation: 'Allāhu Akbar, Allāhu Akbar',
      meaning: 'Allah is the Greatest, Allah is the Greatest.',
    ),
    EkamotLine(
      arabic: 'لَا إِلٰهَ إِلَّا اللَّهُ',
      repeatBadge: '1×',
      pronunciation: 'Lā ilāha illallāh',
      meaning: 'There is no deity worthy of worship except Allah.',
    ),
  ];
}
