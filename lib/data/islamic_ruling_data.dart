import '../models/islamic_ruling_models.dart';
import '../models/prayer_models.dart';

class IslamicRulingData {
  const IslamicRulingData._();

  static List<ShariahConditionItem> conditionsFor(AppLanguage language) =>
      language == AppLanguage.bangla ? _banglaConditions : _englishConditions;

  static List<ShariahReferenceItem> referencesFor(AppLanguage language) =>
      language == AppLanguage.bangla ? _banglaReferences : _englishReferences;

  static const List<ShariahConditionItem> _banglaConditions = [
    ShariahConditionItem(
      number: '1',
      title: 'তাকবীরে তাহরীমার আগেই সেটআপ সম্পন্ন করুন',
      body:
          'সালাত নির্বাচন, ইকামত দেখা এবং "শুরু করুন" বাটনে ট্যাপ করে ফোন জায়নামাজে রাখার কাজ অবশ্যই "আল্লাহু আকবার" বলে নামাজ শুরু করার আগেই শেষ করুন। নামাজের ভেতরে ফোন হাতে নেওয়া বা মেনু চালানো যাবে না—কারণ ফিকহে "আমলে কাসীর" (অতিরিক্ত নামাজ-বহির্ভূত কাজ) সালাত ভঙ্গ করে।',
    ),
    ShariahConditionItem(
      number: '2',
      title: 'Do Not Disturb (DND) চালু রাখুন ও মেসেজ পড়া থেকে বিরত থাকুন',
      body:
          'হানাফী ফিকহ অনুযায়ী সালাত অবস্থায় বাইরের কোনো লেখা বা মেসেজ দেখে অর্থ বুঝে পাঠ করা ("তাআল্লুম") সালাত নষ্ট বা মাকরূহ করে। তাই নামাজের আগে ফোনে DND / সাইলেন্ট মোড চালু রাখুন যাতে কোনো নোটিফিকেশন স্ক্রিনে না আসে।',
    ),
    ShariahConditionItem(
      number: '3',
      title: 'খুশু-খুযু বজায় রাখুন — কেবল সন্দেহ হলেই তাকান',
      body:
          'কিয়ামে দাঁড়ানো অবস্থায় দৃষ্টি সিজদার স্থানে রাখা সুন্নত। সারাক্ষণ স্ক্রিনের দিকে তাকিয়ে থাকবেন না; কেবল রাকাত বা সিজদাহ নিয়ে সন্দেহ হলেই এক পলক সংখ্যাটি দেখে নিন। অহেতুক সন্দেহ না থাকলে যন্ত্র ছাড়াই নামাজ পড়া উত্তম (আওলা)।',
    ),
    ShariahConditionItem(
      number: '4',
      title: 'প্রাণীর ছবি (তাসবীর) ও মিউজিক থেকে মুক্ত থাকা',
      body:
          'জায়নামাজের সামনে প্রাণীর ছবি থাকলে সালাত মাকরূহ হয়। Rafiqun-এর নামাজ চলাকালীন স্ক্রিনে কোনো প্রাণীর ছবি বা অডিও/মিউজিক নেই—কেবল মৃদু কালো OLED ব্যাকগ্রাউন্ডে সংখ্যা প্রদর্শিত হয়।',
    ),
    ShariahConditionItem(
      number: '5',
      title: 'নিজের নিশ্চিত বিশ্বাস (ইয়াকীন) সর্বদা অগ্রগণ্য',
      body:
          'সেন্সর কেবল একটি সহায়ক মাধ্যম। ঘরের আলো কম থাকার কারণে কখনো গণনায় হেরফের হলে আপনার নিজের নিশ্চিত স্মৃতি (ইয়াকীন) অনুযায়ী আমল করবেন এবং প্রয়োজনে শরীয়তের নিয়মে সাহু সিজদাহ আদায় করবেন।',
    ),
  ];

  static const List<ShariahConditionItem> _englishConditions = [
    ShariahConditionItem(
      number: '1',
      title: 'Complete All Setup Before Takbīratul Iḥrām',
      body:
          'Select your prayer, read Ekamot if needed, tap Start, and place the phone flat on the mat BEFORE saying "Allāhu Akbar" to enter Salah. Never pick up the phone or navigate menus during prayer, as excessive non-prayer movement (‘Amal Kathīr) invalidates Salah.',
    ),
    ShariahConditionItem(
      number: '2',
      title: 'Enable Do Not Disturb (DND) — Do Not Read Messages',
      body:
          'In Hanafi Fiqh, reading and comprehending external written sentences during Salah (Ta‘allum) invalidates or dislikes the prayer. Turn on DND before praying so calls or chat notifications never appear on screen.',
    ),
    ShariahConditionItem(
      number: '3',
      title: 'Preserve Khushū‘ — Glance Only When in Doubt',
      body:
          'In Sunnah, your eyes rest on the place of Sujūd. Do not stare continuously at the screen; glance at the number only if genuine doubt arises. If you do not struggle with forgetfulness, praying without any device is better (Awlā).',
    ),
    ShariahConditionItem(
      number: '4',
      title: 'No Animate Images (Taṣwīr) or Sounds in Salah',
      body:
          'Praying facing images of living beings is Makrūh. Rafiqun’s active prayer HUD uses a pitch-dark OLED display with simple numbers and rings—zero animate images or audio during Salah.',
    ),
    ShariahConditionItem(
      number: '5',
      title: 'Personal Certainty (Yaqīn) Prevails Over Sensors',
      body:
          'Sensors are only a memory aid. If dim lighting ever causes a missed count and you are certain of your Rakat count, always act upon your certainty (Yaqīn) and follow the Shariah rules of Sajdah Sahw when required.',
    ),
  ];

  static const List<ShariahReferenceItem> _banglaReferences = [
    ShariahReferenceItem(
      category: 'আল-কুরআন',
      source: 'সূরা আল-মুমিনূন (২৩:১–২)',
      arabicQuote:
          'قَدْ أَفْلَحَ الْمُؤْمِنُونَ ۝ الَّذِينَ هُمْ فِي صَلَاتِهِمْ خَاشِعُونَ',
      summary:
          '“অবশ্যই মুমিনগণ সফলকাম হয়েছে—যারা নিজেদের সালাতে বিনম্র ও একাগ্রচিত্ত (খুশু অবলম্বনকারী)।” — নামাজে একাগ্রতা বজায় রাখা মূল লক্ষ্য; কোনো উপকরণ যেন মনোযোগ নষ্ট না করে।',
    ),
    ShariahReferenceItem(
      category: 'সহীহ হাদীস (রাকাত গণনায় সন্দেহ ও ইয়াকীন)',
      source: 'সহীহ মুসলিম (হাদীস ৫৭১) ও সুনান আবূ দাউদ (হাদীস ১০২৪)',
      arabicQuote:
          'إِذَا شَكَّ أَحَدُكُمْ فِي صَلَاتِهِ فَلَمْ يَدْرِ كَمْ صَلَّى ثَلَاثًا أَمْ أَرْبَعًا فَلْيَطْرَحِ الشَّكَّ وَلْيَبْنِ عَلَى مَا اسْتَيْقَنَ',
      summary:
          'আবূ সাঈদ খুদরী (রা.) হতে বর্ণিত, রাসূলুল্লাহ ﷺ বলেছেন: “যখন তোমাদের কেউ সালাতে সন্দেহে পড়ে যে সে তিন রাকাত পড়ল নাকি চার রাকাত, তখন সে যেন সন্দেহ ত্যাগ করে এবং যা নিশ্চিত (ইয়াকীন) তার ওপর ভিত্তি করে সালাত পূর্ণ করে...” (সহীহ বুখারী ৪০১ ও সহীহ মুসলিম ৫৭২-এ সাহু সিজদার বিধান বর্ণিত হয়েছে)।',
    ),
    ShariahReferenceItem(
      category: 'সহীহ হাদীস (নামাজের স্থানে মনোযোগ বিঘ্নকারী বস্তু বর্জন)',
      source: 'সহীহ বুখারী (হাদীস ৩৭৩, ৭৫২) ও সহীহ মুসলিম (হাদীস ৫৫৬)',
      arabicQuote: 'فَإِنَّهَا أَلْهَتْنِي آنِفًا عَنْ صَلَاتِي',
      summary:
          'আয়েশা (রা.) হতে বর্ণিত: নকশাযুক্ত চাদরে নামাজ পড়ার পর নবীজী ﷺ তা সরিয়ে সাধারণ চাদর আনতে বলেন, কারণ এর নকশা নামাজের মনোযোগে বিঘ্ন ঘটিয়েছিল। এজন্যই স্ক্রিনে লো-গ্লেয়ার কালো মোড রাখা হয়েছে।',
    ),
    ShariahReferenceItem(
      category: 'ক্লাসিক্যাল ফিকহ ও উসূলী কায়েদা',
      source:
          'রাদ্দুল মুহতার / ফতোয়ায়ে শামী (ইবনে আবিদীন, ১/৬২৪–৬৩৫); আল-ফাতাওয়া আল-হিন্দিয়্যাহ (১/১০১–১০৫); আল-আশবাহ ওয়ান নাযাইর (ইবনে নুজাইম); আল-মাজমূ (ইমাম নববী)',
      arabicQuote:
          'اليَقِينُ لَا يَزُولُ بِالشَّكِّ • وَالأَصْلُ فِي الأَشْيَاءِ الإِبَاحَةُ',
      summary:
          '১) হানাফী ও জমহূর ফুকাহায়ে কেরামের মতে, নামাজের বিশুদ্ধতা রক্ষার প্রয়োজনে আমলে কাসীর (অতিরিক্ত নড়াচড়া) ছাড়া হিসাব রাখার সহায়ক উপায় জায়েয। ২) তবে নামাজের ভেতর বাইরের বাক্য পাঠ ও অনুধাবন ("তাআল্লুম") থেকে বিরত থাকা জরুরি। ৩) ফিকহী মূলনীতি: “নিশ্চিত বিষয় সন্দেহ দ্বারা দূর হয় না।”',
    ),
    ShariahReferenceItem(
      category: 'সমকালীন ফতোয়া (ডিজিটাল রাকাত কাউন্টার জায়নামাজ)',
      source:
          'সংযুক্ত আরব আমিরাত সরকারি ফতোয়া বোর্ড (GAIAE) এবং সমকালীন ফিকহী ফতোয়া (IslamQA Fatwa #221609)',
      summary:
          'বয়স্ক, ভুলে যাওয়া বা ওয়াসওয়াসায় আক্রান্ত মুসল্লিদের জন্য সেন্সরযুক্ত রাকাত গণনাকারী জায়নামাজ/ডিভাইস ব্যবহার করা জায়েয ঘোষিত হয়েছে—শর্ত হলো তাতে কোনো প্রাণীর ছবি ও বাদ্যযন্ত্র থাকবে না এবং মুসল্লি অকারণে স্ক্রিনের দিকে তাকিয়ে খুশু নষ্ট করবেন না।',
    ),
  ];

  static const List<ShariahReferenceItem> _englishReferences = [
    ShariahReferenceItem(
      category: 'Al-Qur’an',
      source: 'Surah Al-Mu’minūn (23:1–2)',
      arabicQuote:
          'قَدْ أَفْلَحَ الْمُؤْمِنُونَ ۝ الَّذِينَ هُمْ فِي صَلَاتِهِمْ خَاشِعُونَ',
      summary:
          '“Successful indeed are the believers — those who humble themselves with focus (Khushū‘) in their prayer.” Any aid on the mat must serve prayer completeness without distracting the heart.',
    ),
    ShariahReferenceItem(
      category: 'Ṣaḥīḥ Hadith (Doubt in Rakat Count & Certainty)',
      source:
          'Ṣaḥīḥ Muslim (Hadith 571) & Sunan Abī Dāwūd (Hadith 1024); Ṣaḥīḥ al-Bukhārī (Hadith 401)',
      arabicQuote:
          'إِذَا شَكَّ أَحَدُكُمْ فِي صَلَاتِهِ فَلَمْ يَدْرِ كَمْ صَلَّى ثَلَاثًا أَمْ أَرْبَعًا فَلْيَطْرَحِ الشَّكَّ وَلْيَبْنِ عَلَى مَا اسْتَيْقَنَ',
      summary:
          'Abū Sa‘īd al-Khudrī (RA) reported that the Prophet ﷺ said: “When one of you doubts in his prayer and does not know whether he prayed three or four Rakats, let him cast aside doubt and build upon what he is certain of...”',
    ),
    ShariahReferenceItem(
      category: 'Ṣaḥīḥ Hadith (Avoiding Visual Distraction in Prayer)',
      source:
          'Ṣaḥīḥ al-Bukhārī (Hadith 373 & 752) & Ṣaḥīḥ Muslim (Hadith 556)',
      arabicQuote: 'فَإِنَّهَا أَلْهَتْنِي آنِفًا عَنْ صَلَاتِي',
      summary:
          'Narrated ‘Ā’ishah (RA): The Prophet ﷺ removed a patterned garment because its markings distracted his focus in prayer—establishing the juristic rule that the prayer mat view must remain plain and non-distracting.',
    ),
    ShariahReferenceItem(
      category: 'Classical Fiqh & Legal Maxims',
      source:
          'Radd al-Muḥtār (Ibn ‘Ābidīn, Vol. 1, Bāb mā yufsidu aṣ-Ṣalāh); Al-Fatāwā al-Hindiyyah (Vol. 1); Al-Ashbāh wan-Naẓā’ir (Ibn Nujaym); Al-Majmū‘ (Imām an-Nawawī)',
      arabicQuote:
          'اليَقِينُ لَا يَزُولُ بِالشَّكِّ • وَالأَصْلُ فِي الأَشْيَاءِ الإِبَاحَةُ',
      summary:
          '1) Keeping count of Rakats/Tasbīḥ without excessive movement (‘Amal Kathīr) does not invalidate Salah. 2) Reading and mentally processing outside text during prayer (Ta‘allum) must be avoided in Hanafi Fiqh (only glance at the numeral if needed, with DND enabled). 3) Legal maxim: “Certainty is never overruled by doubt.”',
    ),
    ShariahReferenceItem(
      category: 'Contemporary Fatwas on Smart Rakat Counters',
      source:
          'General Authority of Islamic Affairs & Endowments (UAE Official Fatwa Center); Contemporary Fiqh Rulings (IslamQA Fatwa #221609)',
      summary:
          'Contemporary scholars permit electronic Rakat-counting prayer mats and hands-free counters for forgetful or elderly worshippers, provided they are free of animate images (Taṣwīr) and music, and are not stared at continuously.',
    ),
  ];
}
