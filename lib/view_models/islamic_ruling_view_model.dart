import '../data/islamic_ruling_data.dart';
import '../models/islamic_ruling_models.dart';
import '../models/prayer_models.dart';

/// MVVM Presentation ViewModel for the Islamic Ruling & Shariah Guidelines screen.
class IslamicRulingViewModel {
  const IslamicRulingViewModel(this.language);

  final AppLanguage language;

  bool get isBangla => language == AppLanguage.bangla;

  String get pageTitle =>
      isBangla ? 'শারঈ বিধান ও নির্দেশনা' : 'Islamic Ruling & Guidelines';

  String get toggleLanguageButtonLabel => isBangla ? 'EN' : 'বাংলা';

  String get verdictBadge => isBangla
      ? 'শর্তসাপেক্ষে জায়েয (Permissible / Jā’iz)'
      : 'Permissible (Jā’iz) with Shariah Conditions';

  String get verdictSummary => isBangla
      ? 'ইসলামী ফিকহ অনুযায়ী, একাকী সালাত আদায়ের সময় যাদের রাকাত বা সিজদাহ সংখ্যা নিয়ে প্রায়ই ভুল বা ওয়াসওয়াসা (সন্দেহ) হয়, তাদের জন্য জায়নামাজে হাত-বিহীন (Hands-free) রাকাত গণনাকারী ব্যবহার করা জায়েয এবং সালাত সহীহ হবে—যদি নিচের শারঈ শর্তগুলো মেনে চলা হয়।'
      : 'According to Islamic jurisprudence (Fiqh), using a hands-free Rakat & Sujud counter on the prayer mat is permissible (Jā’iz) and Salah remains valid (Ṣaḥīḥ) for worshippers who experience forgetfulness or doubt (Waswasah) when praying alone, provided the Shariah conditions below are observed.';

  String get conditionsHeading => isBangla
      ? 'সালাত সহীহ রাখার ৫টি আবশ্যকীয় শর্ত'
      : '5 Shariah Conditions During Salah';

  List<ShariahConditionItem> get conditions =>
      IslamicRulingData.conditionsFor(language);

  String get referencesHeading => isBangla
      ? 'কুরআন, সহীহ হাদীস ও ফিকহের দলীলসমূহ'
      : 'Authentic Qur’an, Hadith & Fiqh References';

  List<ShariahReferenceItem> get references =>
      IslamicRulingData.referencesFor(language);

  String get disclaimer => isBangla
      ? 'দ্রষ্টব্য: এই সারসংক্ষেপটি নির্ভরযোগ্য ফিকহী গ্রন্থ ও ফতোয়ার আলোকে সচেতনতার জন্য সংযোজিত হয়েছে। ব্যক্তিগত বা বিশেষ মাসআলার ক্ষেত্রে আপনার স্থানীয় বিজ্ঞ মুফতি বা ইমামের পরামর্শ নিন।'
      : 'Note: This summary is provided for educational guidance based on established Fiqh sources. For personal rulings specific to your Madhhab, please consult a qualified local Mufti or Imam.';
}
