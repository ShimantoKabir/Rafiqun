import '../models/prayer_recitation_models.dart';

class PrayerRecitationsData {
  const PrayerRecitationsData._();

  static const List<PrayerRecitationItem> all = [
    // 1. Takbiratul Ihram
    PrayerRecitationItem(
      id: 'takbir',
      kind: RecitationKind.dua,
      titleBn: 'তাকবীরে তাহরীমা ও ওঠা-বসার তাকবীর',
      titleEn: 'Takbīratul Iḥrām & Transition Takbīr',
      whenRecitedBn: 'নামাজ শুরু ও এক রুকন থেকে অন্য রুকনে যাওয়ার সময়',
      whenRecitedEn: 'Starting Salah & moving between postures',
      arabic: 'اللَّهُ أَكْبَرُ',
      pronunciationBn: 'আল্লাহু আকবার।',
      transliterationEn: 'Allāhu Akbar.',
      banglaMeaning: 'আল্লাহ সর্বশ্রেষ্ঠ, সবচেয়ে মহান।',
      englishMeaning: 'Allah is the Greatest.',
    ),

    // 2. Sana
    PrayerRecitationItem(
      id: 'sana',
      kind: RecitationKind.dua,
      titleBn: 'ছানা (সুবহানাকাল্লাহুম্মা)',
      titleEn: 'Sanā (Subḥānakallāhumma)',
      whenRecitedBn: '১ম রাকাতে তাকবীরে তাহরীমার পর হাত বেঁধে',
      whenRecitedEn: 'In the 1st Rakat right after Takbīratul Iḥrām',
      arabic:
          'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، وَتَبَارَكَ اسْمُكَ، وَتَعَالَىٰ جَدُّكَ، وَلَا إِلَٰهَ غَيْرُكَ',
      pronunciationBn:
          'সুবহানাকাল্লাহুম্মা ওয়া বিহামদিকা, ওয়া তাবারাকাসমুকা, ওয়া তা‘আলা জাদ্দুকা, ওয়া লা ইলাহা গাইরুক।',
      transliterationEn:
          'Subḥānakallāhumma wa biḥamdika, wa tabārakasmuka, wa ta‘ālā jadduka, wa lā ilāha ghayruk.',
      banglaMeaning:
          'হে আল্লাহ! আমি আপনার পবিত্রতা ও মহিমা ঘোষণা করছি আপনার প্রশংসার সাথে। আপনার নাম অতি বরকতময়, আপনার মর্যাদা অতি সমুন্নত এবং আপনি ছাড়া কোনো সত্য উপাস্য নেই।',
      englishMeaning:
          'Glory be to You, O Allah, and all praise is Yours. Blessed is Your Name, exalted is Your Majesty, and there is no deity worthy of worship besides You.',
    ),

    // 3. Dua al-Istiftah (Allahumma ba'id bayni)
    PrayerRecitationItem(
      id: 'dua_istiftah_baid',
      kind: RecitationKind.dua,
      titleBn: 'দোয়ায়ে ইসতিফতাহ (আল্লাহুম্মা বা‘ইদ বাইনী)',
      titleEn: 'Du‘ā’ al-Istiftāḥ (Allāhumma bā‘id baynī)',
      whenRecitedBn: '১ম রাকাতে তাকবীরে তাহরীমার পর (সহীহ বুখারী ৭৪৪ ও মুসলিম ৫৯৮)',
      whenRecitedEn:
          'Opening supplication after Takbīratul Iḥrām (Bukhārī 744 & Muslim 598)',
      arabic:
          'اللَّهُمَّ بَاعِدْ بَيْنِي وَبَيْنَ خَطَايَايَ كَمَا بَاعَدْتَ بَيْنَ الْمَشْرِقِ وَالْمَغْرِبِ، اللَّهُمَّ نَقِّنِي مِنَ الْخَطَايَا كَمَا يُنَقَّى الثَّوْبُ الْأَبْيَضُ مِنَ الدَّنَسِ، اللَّهُمَّ اغْسِلْ خَطَايَايَ بِالْمَاءِ وَالثَّلْجِ وَالْبَرَدِ',
      pronunciationBn:
          'আল্লাহুম্মা বা‘ইদ বাইনী ওয়া বাইনা খাতায়াইয়া কামা বা‘আদতা বাইনাল মাশরিকি ওয়াল মাগরিব। আল্লাহুম্মা নাক্কিনী মিনাল খাতায়া কামা ইউনাক্কাস সাওবুল আবয়্যাদু মিনাদ দানাস। আল্লাহুম্মাগসিল খাতায়াইয়া বিল মা-ই ওয়াস সালজি ওয়াল বারাদ।',
      transliterationEn:
          'Allāhumma bā‘id baynī wa bayna khaṭāyāya kamā bā‘adta baynal-mashriqi wal-maghrib. Allāhumma naqqinī minal-khaṭāyā kamā yunaqqath-thawbul-abyaḍu minad-danas. Allāhummaghsil khaṭāyāya bil-mā’i wath-thalji wal-barad.',
      banglaMeaning:
          'হে আল্লাহ! আমার ও আমার গুনাহসমূহের মাঝে এমন দূরত্ব সৃষ্টি করে দিন, যেমন দূরত্ব আপনি পূর্ব ও পশ্চিমের মাঝে সৃষ্টি করেছেন। হে আল্লাহ! আমাকে গুনাহসমূহ থেকে এমনভাবে পবিত্র করুন, যেমন সাদা কাপড় ময়লা থেকে পরিষ্কার করা হয়। হে আল্লাহ! আমার গুনাহসমূহ পানি, বরফ ও শিশির দ্বারা ধুয়ে পবিত্র করে দিন।',
      englishMeaning:
          'O Allah, distance me from my sins just as You have distanced the East from the West. O Allah, purify me of my sins as a white garment is cleansed of dirt. O Allah, wash away my sins with water, snow, and hail.',
    ),

    // 3. Ta'awwudh & Tasmiyah
    PrayerRecitationItem(
      id: 'taawwudh_bismillah',
      kind: RecitationKind.dua,
      titleBn: 'তাআউয ও তাসমিয়্যাহ (আউযুবিল্লাহ ও বিসমিল্লাহ)',
      titleEn: 'Ta‘awwudh & Bismillāh',
      whenRecitedBn: 'ছানার পর সূরা ফাতিহা শুরু করার আগে',
      whenRecitedEn: 'Before reciting Surah Al-Fātiḥah',
      arabic:
          'أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ ۝ بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      pronunciationBn:
          'আ‘উযু বিল্লাহি মিনাশ শাইতানির রাজীম। বিসমিল্লাহির রাহমানির রাহীম।',
      transliterationEn:
          'A‘ūdhu billāhi minash-shayṭānir-rajīm. Bismillāhir-Raḥmānir-Raḥīm.',
      banglaMeaning:
          'বিতাড়িত শয়তান থেকে আমি আল্লাহর কাছে আশ্রয় প্রার্থনা করছি। পরম করুণাময়, অতি দয়ালু আল্লাহর নামে শুরু করছি।',
      englishMeaning:
          'I seek refuge in Allah from the accursed Satan. In the name of Allah, the Most Compassionate, the Most Merciful.',
    ),

    // 4. Surah Al-Fatihah
    PrayerRecitationItem(
      id: 'surah_fatihah',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আল-ফাতিহা (১:১–৭)',
      titleEn: 'Surah Al-Fātiḥah (1:1–7)',
      whenRecitedBn: 'প্রতি রাকাতে দাঁড়ানো অবস্থায় (কিয়ামে) আবশ্যক',
      whenRecitedEn: 'Recited standing (Qiyām) in every Rakat',
      arabic:
          'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ۝ الرَّحْمَٰنِ الرَّحِيمِ ۝ مَالِكِ يَوْمِ الدِّينِ ۝ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۝ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ۝ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
      pronunciationBn:
          'আলহামদু লিল্লাহি রাব্বিল ‘আলামীন। আর-রাহমানির রাহীম। মালিকি ইয়াওমিদ্দীন। ইয়্যাকা না‘বুদু ওয়া ইয়্যাকা নাসতা‘ঈন। ইহদিনাস সিরাতাল মুসতাকীম। সিরাতাল্লাযীনা আন‘আমতা ‘আলাইহিম, গাইরিল মাগদূবি ‘আলাইহিম ওয়ালাদ দোয়াল্লীন। (আমীন)',
      transliterationEn:
          'Al-ḥamdu lillāhi Rabbil-‘ālamīn. Ar-Raḥmānir-Raḥīm. Māliki yawmid-dīn. Iyyāka na‘budu wa iyyāka nasta‘īn. Ihdinaṣ-ṣirāṭal-mustaqīm. Ṣirāṭalladhīna an‘amta ‘alayhim, ghayril-maghḍūbi ‘alayhim wa laḍ-ḍāllīn. (Āmīn)',
      banglaMeaning:
          'সকল প্রশংসা আল্লাহর জন্য, যিনি বিশ্বজগতের পালনকর্তা। যিনি পরম করুণাময়, অতি দয়ালু। যিনি বিচার দিবসের মালিক। আমরা কেবল আপনারই ইবাদত করি এবং কেবল আপনারই কাছে সাহায্য চাই। আমাদেরকে সরল পথ প্রদর্শন করুন—তাদের পথ, যাদের প্রতি আপনি অনুগ্রহ করেছেন; তাদের পথ নয়, যাদের ওপর গজব নিপতিত হয়েছে এবং যারা পথভ্রষ্ট হয়েছে। (হে আল্লাহ, কবুল করুন)',
      englishMeaning:
          'All praise is for Allah, Lord of all worlds—the Most Compassionate, Most Merciful, Master of the Day of Judgment. You alone we worship and You alone we ask for help. Guide us along the Straight Path—the path of those You have blessed, not those who earned anger or those who went astray.',
    ),

    // 5. Surah Al-Asr
    PrayerRecitationItem(
      id: 'surah_asr',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আল-আসর (১০৩:১–৩)',
      titleEn: 'Surah Al-‘Aṣr (103:1–3)',
      whenRecitedBn: 'সূরা ফাতিহার পর কিরাআতে পঠিত ছোট সূরা',
      whenRecitedEn: 'Short Surah recited after Al-Fātiḥah',
      arabic:
          'وَالْعَصْرِ ۝ إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ ۝ إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
      pronunciationBn:
          'ওয়াল ‘আসর। ইন্নাল ইনসানা লাফী খুসর। ইল্লাল্লাযীনা আমানূ ওয়া ‘আমিলুস সালিহাতি ওয়া তাওয়াসাও বিল হাক্কি ওয়া তাওয়াসাও বিস সাবর।',
      transliterationEn:
          'Wal-‘aṣr. Innal-insāna lafī khusr. Illalladhīna āmanū wa ‘amiluṣ-ṣāliḥāti wa tawāṣaw bil-ḥaqqi wa tawāṣaw biṣ-ṣabr.',
      banglaMeaning:
          'সময়ের শপথ! নিশ্চয়ই মানুষ ক্ষতির মধ্যে রয়েছে—তবে তারা ছাড়া, যারা ঈমান এনেছে, সৎকাজ করেছে এবং পরস্পরকে সত্যের উপদেশ দিয়েছে ও ধৈর্যের উপদেশ দিয়েছে।',
      englishMeaning:
          'By time! Indeed, mankind is in loss—except those who believe, do righteous deeds, and urge one another to truth and patience.',
    ),

    // 6. Surah Al-Kawthar
    PrayerRecitationItem(
      id: 'surah_kawthar',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আল-কাওসার (১০৮:১–৩)',
      titleEn: 'Surah Al-Kawthar (108:1–3)',
      whenRecitedBn: 'সূরা ফাতিহার পর কিরাআতে পঠিত ছোট সূরা',
      whenRecitedEn: 'Short Surah recited after Al-Fātiḥah',
      arabic:
          'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ ۝ فَصَلِّ لِرَبِّكَ وَانْحَرْ ۝ إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ',
      pronunciationBn:
          'ইন্না আ‘তাইনাকাল কাওসার। ফাসাল্লি লিরাব্বিকা ওয়ানহার। ইন্না শানিআকা হুওয়াল আবতার।',
      transliterationEn:
          'Innā a‘ṭaynākal-kawthar. Faṣalli lirabbika wanḥar. Inna shāni’aka huwal-abtar.',
      banglaMeaning:
          'নিশ্চয়ই আমি আপনাকে কাওসার (প্রভূত কল্যাণ ও জান্নাতের ঝর্ণাধারা) দান করেছি। অতএব আপনার প্রতিপালকের উদ্দেশ্যে সালাত আদায় করুন এবং কুরবানি করুন। নিশ্চয়ই আপনার শত্রুই নির্বংশ ও শেকড়হীন।',
      englishMeaning:
          'Indeed, We have granted you Al-Kawthar (abundant goodness). So pray to your Lord and sacrifice. Truly, your enemy is the one cut off.',
    ),

    // 7. Surah Al-Ikhlas
    PrayerRecitationItem(
      id: 'surah_ikhlas',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আল-ইখলাস (১১২:১–৪)',
      titleEn: 'Surah Al-Ikhlāṣ (112:1–4)',
      whenRecitedBn: 'সূরা ফাতিহার পর সর্বাধিক পঠিত ছোট সূরা',
      whenRecitedEn: 'Frequently recited short Surah after Al-Fātiḥah',
      arabic:
          'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
      pronunciationBn:
          'কুল হুওয়াল্লাহু আহাদ। আল্লাহুস সামাদ। লাম ইয়ালিদ ওয়া লাম ইউলাদ। ওয়া লাম ইয়াকুল্লাহু কুফুওয়ান আহাদ।',
      transliterationEn:
          'Qul Huwallāhu Aḥad. Allāhuṣ-Ṣamad. Lam yalid wa lam yūlad. Wa lam yakun lahu kufuwan aḥad.',
      banglaMeaning:
          'বলুন, তিনি আল্লাহ—এক ও অদ্বিতীয়। আল্লাহ অমুখাপেক্ষী (সবাই তাঁর মুখাপেক্ষী)। তিনি কাউকে জন্ম দেননি এবং তাঁকেও জন্ম দেওয়া হয়নি। আর তাঁর সমতুল্য কেউই নেই।',
      englishMeaning:
          'Say: He is Allah, the One. Allah, the Self-Sufficient Refuge. He neither begets nor is born, nor is there any equivalent to Him.',
    ),

    // 8. Surah Al-Falaq
    PrayerRecitationItem(
      id: 'surah_falaq',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আল-ফালাক (১১৩:১–৫)',
      titleEn: 'Surah Al-Falaq (113:1–5)',
      whenRecitedBn: 'সূরা ফাতিহার পর পঠিত সূরা',
      whenRecitedEn: 'Short Surah recited after Al-Fātiḥah',
      arabic:
          'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِنْ شَرِّ مَا خَلَقَ ۝ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ۝ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      pronunciationBn:
          'কুল আ‘উযু বিরাব্বিল ফালাক। মিন শাররি মা খালাক। ওয়া মিন শাররি গাসিকিন ইযা ওয়াকাব। ওয়া মিন শাররিন নাফফাসাতি ফিল ‘উকাদ। ওয়া মিন শাররি হাসিদিন ইযা হাসাদ।',
      transliterationEn:
          'Qul a‘ūdhu birabbil-falaq. Min sharri mā khalaq. Wa min sharri ghāsiqin idhā waqab. Wa min sharrin-naffāthāti fil-‘uqad. Wa min sharri ḥāsidin idhā ḥasad.',
      banglaMeaning:
          'বলুন, আমি আশ্রয় চাচ্ছি ঊষার স্রষ্টার কাছে—তিনি যা সৃষ্টি করেছেন তার অনিষ্ট হতে, অন্ধকার রাতের অনিষ্ট হতে যখন তা গভীর হয়, গ্রন্থিতে ফুঁৎকারদানকারী জাদুকরদের অনিষ্ট হতে এবং হিংসুকের অনিষ্ট হতে যখন সে হিংসা করে।',
      englishMeaning:
          'Say: I seek refuge in the Lord of daybreak—from the evil of what He created, from the evil of darkness when it settles, from the evil of blowers in knots, and from the evil of an envier when he envies.',
    ),

    // 9. Surah An-Nas
    PrayerRecitationItem(
      id: 'surah_nas',
      kind: RecitationKind.surah,
      titleBn: 'সূরা আন-নাস (১১৪:১–৬)',
      titleEn: 'Surah An-Nās (114:1–6)',
      whenRecitedBn: 'সূরা ফাতিহার পর পঠিত সূরা',
      whenRecitedEn: 'Short Surah recited after Al-Fātiḥah',
      arabic:
          'قُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ۝ مِنَ الْجِنَّةِ وَالنَّاسِ',
      pronunciationBn:
          'কুল আ‘উযু বিরাব্বিন নাস। মালিকিন নাস। ইলাহিন নাস। মিন শাররিল ওয়াসওয়াসিল খান্নাস। আল্লাযী ইউওয়াসউইসু ফী সুদূরিন নাস। মিনাল জিন্নাতি ওয়ান নাস।',
      transliterationEn:
          'Qul a‘ūdhu birabbin-nās. Malikin-nās. Ilāhin-nās. Min sharril-waswāsil-khannās. Alladhī yuwaswisu fī ṣudūrin-nās. Minal-jinnati wan-nās.',
      banglaMeaning:
          'বলুন, আমি আশ্রয় প্রার্থনা করছি মানুষের প্রতিপালকের, মানুষের অধিপতির, মানুষের উপাস্যের কাছে—আত্মগোপনকারী কুমন্ত্রণাদাতার অনিষ্ট হতে, যে মানুষের অন্তরে কুমন্ত্রণা দেয়—জ্বিনদের মধ্য হতে ও মানুষের মধ্য হতে।',
      englishMeaning:
          'Say: I seek refuge in the Lord of mankind, the Sovereign of mankind, the God of mankind—from the evil of the retreating whisperer who whispers into the hearts of mankind, from among jinn and humans.',
    ),

    // 10. Ruku Tasbih
    PrayerRecitationItem(
      id: 'ruku_tasbih',
      kind: RecitationKind.dua,
      titleBn: 'রুকুর তাসবীহ',
      titleEn: 'Tasbīḥ in Rukū‘ (Bowing)',
      whenRecitedBn: 'প্রতি রাকাতে রুকু অবস্থায় (কমপক্ষে ৩ বার)',
      whenRecitedEn: 'While bowing in Rukū‘ (3 times or more)',
      arabic: 'سُبْحَانَ رَبِّيَ الْعَظِيمِ',
      pronunciationBn: 'সুবহানা রাব্বিয়াল ‘আযীম।',
      transliterationEn: 'Subḥāna Rabbiyal-‘Aẓīm.',
      banglaMeaning: 'মহান ও সুমহান আমার প্রতিপালকের পবিত্রতা ঘোষণা করছি।',
      englishMeaning: 'Glory be to my Lord, the Almighty.',
    ),

    // 11. Rising from Ruku (Tasmi & Tahmid)
    PrayerRecitationItem(
      id: 'tasmi_tahmid',
      kind: RecitationKind.dua,
      titleBn: 'রুকু থেকে ওঠার দোয়া (তাসমী ও তাহমীদ)',
      titleEn: 'Rising from Rukū‘ (Tasmī‘ & Taḥmīd)',
      whenRecitedBn: 'রুকু থেকে সোজা হয়ে দাঁড়ানোর সময় (কওমায়)',
      whenRecitedEn: 'While rising from Rukū‘ and standing upright',
      arabic:
          'سَمِعَ اللَّهُ لِمَنْ حَمِدَهُ ۝ رَبَّنَا لَكَ الْحَمْدُ',
      pronunciationBn: 'সামি‘আল্লাহু লিমান হামিদাহ। রাব্বানা লাকাল হামদ।',
      transliterationEn: 'Sami‘allāhu liman ḥamidah. Rabbanā lakal-ḥamd.',
      banglaMeaning:
          'যে ব্যক্তি আল্লাহর প্রশংসা করে, আল্লাহ তার কথা শোনেন। হে আমাদের প্রতিপালক! সকল প্রশংসা কেবল আপনারই জন্য।',
      englishMeaning:
          'Allah hears whoever praises Him. Our Lord, to You belongs all praise.',
    ),

    // 12. Sujud Tasbih
    PrayerRecitationItem(
      id: 'sujud_tasbih',
      kind: RecitationKind.dua,
      titleBn: 'সিজদার তাসবীহ',
      titleEn: 'Tasbīḥ in Sujūd (Prostration)',
      whenRecitedBn: 'প্রতিটি সিজদায় (কমপক্ষে ৩ বার)',
      whenRecitedEn: 'In every prostration / Sujūd (3 times or more)',
      arabic: 'سُبْحَانَ رَبِّيَ الْأَعْلَىٰ',
      pronunciationBn: 'সুবহানা রাব্বিয়াল আ‘লা।',
      transliterationEn: 'Subḥāna Rabbiyal-A‘lā.',
      banglaMeaning: 'সর্বোচ্চ ও সুমহান আমার প্রতিপালকের পবিত্রতা ঘোষণা করছি।',
      englishMeaning: 'Glory be to my Lord, the Most High.',
    ),

    // 13. Jalsa (Between Two Sujuds)
    PrayerRecitationItem(
      id: 'jalsa_dua',
      kind: RecitationKind.dua,
      titleBn: 'দুই সিজদার মাঝের দোয়া (জলসা)',
      titleEn: 'Supplication Between Two Sujūds (Jalsah)',
      whenRecitedBn: '১ম সিজদাহ থেকে উঠে ২য় সিজদায় যাওয়ার আগে বসে',
      whenRecitedEn: 'Sitting briefly between the two prostrations',
      arabic:
          'اللَّهُمَّ اغْفِرْ لِي وَارْحَمْنِي وَاهْدِنِي وَعَافِنِي وَارْزُقْنِي',
      pronunciationBn:
          'আল্লাহুম্মাগফির লী, ওয়ারহামনী, ওয়াহদিনী, ওয়া ‘আফিনী, ওয়ারযুকনী।',
      transliterationEn:
          'Allāhummaghfir lī, warḥamnī, wahdinī, wa ‘āfinī, warzuqnī.',
      banglaMeaning:
          'হে আল্লাহ! আমাকে ক্ষমা করুন, আমার প্রতি দয়া করুন, আমাকে সৎপথ দেখান, আমাকে সুস্থতা ও নিরাপত্তা দিন এবং আমাকে উত্তম রিযিক দান করুন।',
      englishMeaning:
          'O Allah, forgive me, have mercy on me, guide me, grant me well-being, and provide for me.',
    ),

    // 14. Tashahhud / At-Tahiyyat
    PrayerRecitationItem(
      id: 'tashahhud',
      kind: RecitationKind.dua,
      titleBn: 'তাশাহহুদ (আত্তাহিয়্যাতু)',
      titleEn: 'Tashahhud (At-Taḥiyyāt)',
      whenRecitedBn: 'প্রথম বৈঠক ও শেষ বৈঠকে বসে পঠিত',
      whenRecitedEn: 'Recited while sitting in 1st and Final Tashahhud',
      arabic:
          'التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ، السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللَّهِ وَبَرَكَاتُهُ، السَّلَامُ عَلَيْنَا وَعَلَىٰ عِبَادِ اللَّهِ الصَّالِحِينَ، أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا اللَّهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
      pronunciationBn:
          'আত্তাহিয়্যাতু লিল্লাহি ওয়াস সালাওয়াতু ওয়াত তাইয়্যিবাত। আসসালামু ‘আলাইকা আইয়্যুহান নাবিয়্যু ওয়া রাহমাতুল্লাহি ওয়া বারাকাতুহ। আসসালামু ‘আলাইনা ওয়া ‘আলা ‘ইবাদিল্লাহিস সালিহীন। আশহাদু আল লা ইলাহা ইল্লাল্লাহু ওয়া আশহাদু আন্না মুহাম্মাদান ‘আবদুহু ওয়া রাসূলুহ।',
      transliterationEn:
          'At-taḥiyyātu lillāhi waṣ-ṣalawātu waṭ-ṭayyibāt. As-salāmu ‘alayka ayyuhan-nabiyyu wa raḥmatullāhi wa barakātuh. As-salāmu ‘alaynā wa ‘alā ‘ibādillāhiṣ-ṣāliḥīn. Ashhadu an lā ilāha illallāhu wa ashhadu anna Muḥammadan ‘abduhu wa rasūluh.',
      banglaMeaning:
          'আমাদের সকল মৌখিক ইবাদত, দৈহিক ইবাদত ও আর্থিক পবিত্র আমলসমূহ আল্লাহরই জন্য। হে নবী! আপনার ওপর শান্তি এবং আল্লাহর রহমত ও বরকত বর্ষিত হোক। আমাদের ওপর এবং আল্লাহর নেককার বান্দাদের ওপরও শান্তি বর্ষিত হোক। আমি সাক্ষ্য দিচ্ছি যে আল্লাহ ছাড়া কোনো উপাস্য নেই এবং আরও সাক্ষ্য দিচ্ছি যে মুহাম্মদ ﷺ তাঁর বান্দা ও রাসূল।',
      englishMeaning:
          'All greetings of reverence, prayers, and pure deeds belong to Allah. Peace be upon you, O Prophet, along with Allah’s mercy and blessings. Peace be upon us and upon the righteous servants of Allah. I bear witness that there is no deity except Allah, and I bear witness that Muhammad ﷺ is His servant and Messenger.',
    ),

    // 15. Durood-e-Ibrahim
    PrayerRecitationItem(
      id: 'durood_ibrahim',
      kind: RecitationKind.dua,
      titleBn: 'দরূদে ইবরাহীম',
      titleEn: 'Durūd-e-Ibrāhīm',
      whenRecitedBn: 'শেষ বৈঠকে তাশাহহুদের পর পঠিত',
      whenRecitedEn: 'Recited in the Final Sitting after Tashahhud',
      arabic:
          'اللَّهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ وَعَلَىٰ آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَىٰ إِبْرَاهِيمَ وَعَلَىٰ آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ ۝ اللَّهُمَّ بَارِكْ عَلَىٰ مُحَمَّدٍ وَعَلَىٰ آلِ مُحَمَّدٍ كَمَا بَارَكْتَ عَلَىٰ إِبْرَاهِيمَ وَعَلَىٰ آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ',
      pronunciationBn:
          'আল্লাহুম্মা সাল্লি ‘আলা মুহাম্মাদিওঁ ওয়া ‘আলা আলি মুহাম্মাদ, কামা সাল্লাইতা ‘আলা ইবরাহীমা ওয়া ‘আলা আলি ইবরাহীম, ইন্নাকা হামীদুম মাজীদ। আল্লাহুম্মা বারিক ‘আলা মুহাম্মাদিওঁ ওয়া ‘আলা আলি মুহাম্মাদ, কামা বারাকতা ‘আলা ইবরাহীমা ওয়া ‘আলা আলি ইবরাহীম, ইন্নাকা হামীদুম মাজীদ।',
      transliterationEn:
          'Allāhumma ṣalli ‘alā Muḥammadin wa ‘alā āli Muḥammad, kamā ṣallayta ‘alā Ibrāhīma wa ‘alā āli Ibrāhīm, innaka Ḥamīdum Majīd. Allāhumma bārik ‘alā Muḥammadin wa ‘alā āli Muḥammad, kamā bārakta ‘alā Ibrāhīma wa ‘alā āli Ibrāhīm, innaka Ḥamīdum Majīd.',
      banglaMeaning:
          'হে আল্লাহ! মুহাম্মদ ﷺ ও তাঁর পরিবারবর্গের ওপর রহমত বর্ষণ করুন, যেমন আপনি ইবরাহীম (আ.) ও তাঁর পরিবারবর্গের ওপর রহমত বর্ষণ করেছিলেন। নিশ্চয়ই আপনি প্রশংসিত ও মহামহিমান্বিত। হে আল্লাহ! মুহাম্মদ ﷺ ও তাঁর পরিবারবর্গের ওপর বরকত দান করুন, যেমন আপনি ইবরাহীম (আ.) ও তাঁর পরিবারবর্গের ওপর বরকত দান করেছিলেন। নিশ্চয়ই আপনি প্রশংসিত ও মহামহিমান্বিত।',
      englishMeaning:
          'O Allah, bestow grace upon Muhammad and the family of Muhammad, just as You bestowed grace upon Ibrahim and the family of Ibrahim; indeed You are Praiseworthy, Glorious. O Allah, bless Muhammad and the family of Muhammad, just as You blessed Ibrahim and the family of Ibrahim; indeed You are Praiseworthy, Glorious.',
    ),

    // 16. Dua Masurah
    PrayerRecitationItem(
      id: 'dua_masurah',
      kind: RecitationKind.dua,
      titleBn: 'দোয়ায়ে মাসূরা',
      titleEn: 'Du‘ā’ Ma’thūrah',
      whenRecitedBn: 'শেষ বৈঠকে দরূদ শরীফের পর সালামের আগে',
      whenRecitedEn: 'Recited after Durūd right before concluding Salām',
      arabic:
          'اللَّهُمَّ إِنِّي ظَلَمْتُ نَفْسِي ظُلْمًا كَثِيرًا وَلَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ فَاغْفِرْ لِي مَغْفِرَةً مِنْ عِنْدِكَ وَارْحَمْنِي إِنَّكَ أَنْتَ الْغَفُورُ الرَّحِيمُ',
      pronunciationBn:
          'আল্লাহুম্মা ইন্নী যালামতু নাফসী যুলমান কাসীরাওঁ ওয়া লা ইয়াগফিরুয যুনূবা ইল্লা আনতা, ফাগফির লী মাগফিরাতাম মিন ‘ইনদিকা ওয়ারহামনী, ইন্নাকা আনতাল গাফূরুর রাহীম।',
      transliterationEn:
          'Allāhumma innī ẓalamtu nafsī ẓulman kathīran wa lā yaghfirudh-dhunūba illā Anta, faghfir lī maghfiratan min ‘indika warḥamnī, innaka Antal-Ghafūrur-Raḥīm.',
      banglaMeaning:
          'হে আল্লাহ! আমি আমার নিজের ওপর অনেক জুলুম (গুনাহ) করেছি, আর আপনি ছাড়া গুনাহ ক্ষমা করার কেউ নেই। অতএব আপনার পক্ষ হতে আমাকে বিশেষ ক্ষমা দান করুন এবং আমার ওপর দয়া করুন। নিশ্চয়ই আপনি পরম ক্ষমাশীল, অতি দয়ালু।',
      englishMeaning:
          'O Allah, I have wronged myself greatly, and none forgives sins except You. So grant me forgiveness from Yourself and have mercy upon me. Indeed, You are the Oft-Forgiving, the Most Merciful.',
    ),

    // 18. Dua Qunoot (Witr - Allahumma inna nasta'inuka)
    PrayerRecitationItem(
      id: 'dua_qunoot',
      kind: RecitationKind.dua,
      titleBn: 'দোয়ায়ে কুনূত (আল্লাহুম্মা ইন্না নাসতা‘ঈনুকা)',
      titleEn: 'Du‘ā’ Qunūt (Allāhumma innā nasta‘īnuka)',
      whenRecitedBn: 'বিতর নামাজের শেষ রাকাতে রুকুর আগে',
      whenRecitedEn: 'Recited in the final Rakat of Witr prayer',
      arabic:
          'اللَّهُمَّ إِنَّا نَسْتَعِينُكَ وَنَسْتَغْفِرُكَ وَنُؤْمِنُ بِكَ وَنَتَوَكَّلُ عَلَيْكَ وَنُثْنِي عَلَيْكَ الْخَيْرَ وَنَشْكُرُكَ وَلَا نَكْفُرُكَ وَنَخْلَعُ وَنَتْرُكُ مَنْ يَفْجُرُكَ ۝ اللَّهُمَّ إِيَّاكَ نَعْبُدُ وَلَكَ نُصَلِّي وَنَسْجُدُ وَإِلَيْكَ نَسْعَىٰ وَنَحْفِدُ وَنَرْجُو رَحْمَتَكَ وَنَخْشَىٰ عَذَابَكَ إِنَّ عَذَابَكَ بِالْكُفَّارِ مُلْحِقٌ',
      pronunciationBn:
          'আল্লাহুম্মা ইন্না নাসতা‘ঈনুকা ওয়া নাসতাগফিরুকা, ওয়া নু’মিনু বিকা ওয়া নাতাওয়াক্কালু ‘আলাইকা, ওয়া নুসনী ‘আলাইকাল খাইর। ওয়া নাশকুরুকা ওয়া লা নাকফুরুকা, ওয়া নাখলা‘উ ওয়া নাতরুকু মাইঁ ইয়াফজুরুক। আল্লাহুম্মা ইয়্যাকা না‘বুদু ওয়া লাকা নুসাল্লী ওয়া নাসজুদু, ওয়া ইলাইকা নাস‘আ ওয়া নাহফিদু, ওয়া নারজূ রাহমাতাকা ওয়া নাখশা ‘আযাবাকা, ইন্না ‘আযাবাকা বিল কুফফারি মুলহিক।',
      transliterationEn:
          'Allāhumma innā nasta‘īnuka wa nastaghfiruka, wa nu’minu bika wa natawakkalu ‘alayka, wa nuthnī ‘alaykal-khayr, wa nashkuruka wa lā nakfuruka, wa nakhla‘u wa natruku man yafjuruk. Allāhumma iyyāka na‘budu wa laka nuṣallī wa nasjudu, wa ilayka nas‘ā wa naḥfidu, wa narjū raḥmataka wa nakhshā ‘adhābaka, inna ‘adhābaka bil-kuffāri mulḥiq.',
      banglaMeaning:
          'হে আল্লাহ! আমরা আপনারই কাছে সাহায্য চাই ও ক্ষমা প্রার্থনা করি, আপনার প্রতি ঈমান রাখি ও আপনার ওপরই ভরসা করি এবং আপনার উত্তম প্রশংসা করি। আমরা আপনার কৃতজ্ঞতা প্রকাশ করি, অকৃতজ্ঞতা করি না; এবং যে আপনার অবাধ্যতা করে তার সাথে সম্পর্ক ছিন্ন করি ও তাকে পরিত্যাগ করি। হে আল্লাহ! আমরা কেবল আপনারই ইবাদত করি, আপনারই জন্য নামাজ পড়ি ও সিজদাহ করি এবং আপনার দিকেই ধাবিত ও অগ্রসর হই। আমরা আপনার রহমতের আশা করি এবং আপনার শাস্তিকে ভয় করি। নিশ্চয়ই আপনার আযাব অবিশ্বাসীদের ওপর আপতিত হবে।',
      englishMeaning:
          'O Allah, we seek Your help and Your forgiveness; we believe in You, rely upon You, and praise You with all goodness. We thank You and are never ungrateful to You, and we forsake whoever disobeys You. O Allah, You alone we worship, to You we pray and prostrate, and toward You we hasten. We hope for Your mercy and fear Your punishment; truly Your punishment overtakes the disbelievers.',
    ),

    // 19. Dua Qunoot (Witr - Allahumma ihdini fiman hadayta)
    PrayerRecitationItem(
      id: 'dua_qunoot_ihdini',
      kind: RecitationKind.dua,
      titleBn: 'দোয়ায়ে কুনূত (আল্লাহুম্মাহদিনী ফীমান হাদাইতা)',
      titleEn: 'Du‘ā’ Qunūt (Allāhummahdinī fīman hadayta)',
      whenRecitedBn: 'বিতর নামাজের কুনূতে পঠিত (সুনান আবূ দাউদ ১৪২৫ ও তিরমিযী ৪৬৪)',
      whenRecitedEn:
          'Recited in Qunūt of Witr prayer (Abū Dāwūd 1425 & Tirmidhī 464)',
      arabic:
          'اللَّهُمَّ اهْدِنِي فِيمَنْ هَدَيْتَ، وَعَافِنِي فِيمَنْ عَافَيْتَ، وَتَوَلَّنِي فِيمَنْ تَوَلَّيْتَ، وَبَارِكْ لِي فِيمَا أَعْطَيْتَ، وَقِنِي شَرَّ مَا قَضَيْتَ، فَإِنَّكَ تَقْضِي وَلَا يُقْضَىٰ عَلَيْكَ، وَإِنَّهُ لَا يَذِلُّ مَنْ وَالَيْتَ، وَلَا يَعِزُّ مَنْ عَادَيْتَ، تَبَارَكْتَ رَبَّنَا وَتَعَالَيْتَ',
      pronunciationBn:
          'আল্লাহুম্মাহদিনী ফীমান হাদাইতা, ওয়া ‘আফিনী ফীমান ‘আফাইতা, ওয়া তাওয়াল্লানী ফীমান তাওয়াল্লাইতা, ওয়া বারিক লী ফীমা আ‘তাইতা, ওয়া কিনী শাররা মা কাদাইতা; ফাইন্নাকা তাকদী ওয়া লা ইউকদা ‘আলাইকা, ওয়া ইন্নাহু লা ইয়াযিল্লু মাঁও ওয়ালাইতা, ওয়া লা ইয়া‘ইযযু মান ‘আদাইতা; তাবারাকতা রাব্বানা ওয়া তা‘আলাইতা।',
      transliterationEn:
          'Allāhummahdinī fīman hadayta, wa ‘āfinī fīman ‘āfayta, wa tawallanī fīman tawallayta, wa bārik lī fīmā a‘ṭayta, wa qinī sharra mā qaḍayta; fa’innaka taqḍī wa lā yuqḍā ‘alayka, wa innahu lā yadhillu man wālayta, wa lā ya‘izzu man ‘ādayta; tabārakta Rabbanā wa ta‘ālayta.',
      banglaMeaning:
          'হে আল্লাহ! আপনি যাদের সৎপথ দেখিয়েছেন তাদের সাথে আমাকেও সৎপথ দেখান, যাদের নিরাপত্তা ও সুস্থতা দিয়েছেন তাদের সাথে আমাকেও নিরাপত্তা দিন, যাদের অভিভাবকত্ব গ্রহণ করেছেন তাদের সাথে আমারও অভিভাবক হোন, আমাকে যা দান করেছেন তাতে বরকত দিন এবং আপনি যা ফয়সালা করেছেন তার অকল্যাণ থেকে আমাকে রক্ষা করুন। কেননা আপনিই ফয়সালা করেন, আপনার ওপর কারও ফয়সালা চলে না। আপনি যার বন্ধু হন সে কখনো অপমানিত হয় না, আর আপনি যার শত্রু হন সে কখনো সম্মানিত হতে পারে না। হে আমাদের প্রতিপালক! আপনি অতি বরকতময় ও সুমহান।',
      englishMeaning:
          'O Allah, guide me among those You have guided, grant me well-being among those You have granted well-being, take me into Your charge among those You have taken into Your charge, bless me in what You have given, and protect me from the evil of what You have decreed. Surely You decree and none can decree over You. None whom You befriend is ever humiliated, and none whom You oppose is ever honored. Blessed are You, our Lord, and Exalted.',
    ),

    // 18. Salam (Tasleem)
    PrayerRecitationItem(
      id: 'salam',
      kind: RecitationKind.dua,
      titleBn: 'সালাম (নামাজ সমাপ্তি)',
      titleEn: 'Taslīm / Salām (Concluding Salah)',
      whenRecitedBn: 'নামাজ শেষে ডানে ও বামে মুখ ফিরিয়ে সালাম দেওয়া',
      whenRecitedEn: 'Turning head right and left to complete the prayer',
      arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
      pronunciationBn: 'আসসালামু ‘আলাইকুম ওয়া রাহমাতুল্লাহ।',
      transliterationEn: 'As-salāmu ‘alaykum wa raḥmatullāh.',
      banglaMeaning: 'আপনাদের ওপর শান্তি ও আল্লাহর রহমত বর্ষিত হোক।',
      englishMeaning: 'Peace and the mercy of Allah be upon you.',
    ),
  ];
}
