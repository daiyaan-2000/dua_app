import '../models/dua_model.dart';

class DuaStaticData {
  static List<DuaModel> initialList = [
    DuaModel(
      id: 1,
      category: "Daily Essentials",
      situation: "Upon Waking Up",
      arabic:
          "اَلْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
      transliteration:
          "Al-hamdulillahil-ladhi ahyana ba'da ma amatana, wa ilayhin-nushur.",
      translation:
          "All praise is for Allah Who gave us life after He had caused us to die (sleep) and to Him is the return.",
      guideline:
          "Recite immediately upon waking up to acknowledge Allah's control over life and death.",
      keywords: ["morning", "wake", "sleep", "daily", "beginning"],
    ),
    DuaModel(
      id: 2,
      category: "Daily Essentials",
      situation: "Before Eating",
      arabic: "بِسْمِ ٱللَّٰهِ",
      transliteration: "Bismillah.",
      translation: "In the Name of Allah.",
      guideline:
          "Say 'Bismillah' before starting. If forgotten mid-meal, say: 'Bismillah fi awwalihi wa akhirih'.",
      keywords: ["food", "meal", "eating", "daily", "blessing", "table"],
    ),
    DuaModel(
      id: 3,
      category: "Health & Illness",
      situation: "For Sickness or Fever (General Ruqyah)",
      arabic: "سورة الفاتحة (٧ مرات), سورة الإخلاص, سورة الفلق, سورة الناس",
      transliteration:
          "Suratul Fatihah (7 times), Suratul Ikhlas, Suratul Falaq, Suratun Nas.",
      translation:
          "Surah Al-Fatiha (7 times), Surah Al-Ikhlas, Surah Al-Falaq, Surah An-Nas.",
      guideline:
          "Recite Al-Fatiha 7 times and/or Ikhlas, Falaq, Naas 3 times, blowing gently over the sick person.",
      keywords: [
        "sickness",
        "fever",
        "illness",
        "cold",
        "pain",
        "ruqyah",
        "healing",
        "disease",
        "mother",
        "cure",
      ],
    ),
    DuaModel(
      id: 9,
      category: "Protection & Safety",
      situation: "For Protection from Harm (Morning/Evening)",
      arabic:
          "بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ",
      transliteration:
          "Bismillahil-ladhi la yadurru ma'as-mihi shay-un fil-ardi wa la fis-sama-i wa huwas-sami'ul-'alim.",
      translation:
          "In the Name of Allah, with Whose Name nothing can cause harm on earth nor in the heavens.",
      guideline:
          "Recite 3 times morning and evening. A strong shield against sudden harm.",
      keywords: [
        "protection",
        "harm",
        "evil eye",
        "safety",
        "morning",
        "evening",
        "shield",
        "affliction",
      ],
    ),
  ];
}
