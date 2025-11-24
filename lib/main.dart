import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart'
    as http; // Assume http package is available in the environment

// --- Utility Functions for TTS Audio (Simplified for Flutter Demo) ---

// In a real Flutter app, audio playback requires native plugins like 'audioplayers'.
// Here, we simulate the logic of generating and preparing audio data from the API.
// Note: Actual playback in this single-file environment will be represented by a simple print.

// Base64 to ArrayBuffer (Placeholder logic for real use)
// In Dart/Flutter, we use base64.decode() for this.
List<int> base64ToBytes(String base64) => base64Decode(base64);

// PCM to WAV conversion (Highly simplified simulation)
// In a real scenario, this logic would be more complex or handled by a plugin.
class AudioData {
  final List<int> pcmData;
  final int sampleRate;
  AudioData(this.pcmData, this.sampleRate);
}

// Function to handle the TTS response processing
AudioData processTtsResponse(Map<String, dynamic> result) {
  final part = result['candidates']?[0]?['content']?['parts']?[0];
  final inlineData = part?['inlineData'];
  final audioData = inlineData?['data'];
  final mimeType = inlineData?['mimeType'];

  if (audioData != null &&
      mimeType != null &&
      mimeType.startsWith("audio/L16")) {
    final RegExp rateRegex = RegExp(r'rate=(\d+)');
    final match = rateRegex.firstMatch(mimeType);
    final sampleRate = match != null ? int.parse(match.group(1)!) : 16000;

    final pcmData = base64ToBytes(audioData);
    return AudioData(pcmData, sampleRate);
  }
  throw Exception("Invalid audio format or missing data.");
}

// --- Static Data for Duas and Guidelines ---
class Dua {
  final int id;
  final String category;
  final String situation;
  final String arabic;
  final String transliteration;
  final String translation;
  final String guideline;
  final List<String> keywords;

  Dua({
    required this.id,
    required this.category,
    required this.situation,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.guideline,
    required this.keywords,
  });

  static List<Dua> initialList = [
    Dua(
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
    Dua(
      id: 2,
      category: "Daily Essentials",
      situation: "Before Eating",
      arabic: "بِسْمِ ٱللَّٰهِ",
      transliteration: "Bismillah.",
      translation: "In the Name of Allah.",
      guideline:
          "Say 'Bismillah' before starting. If forgotten mid-meal, say: 'Bismillah fi awwalihi wa akhirih' (In the Name of Allah, in the beginning and at the end of it).",
      keywords: ["food", "meal", "eating", "daily", "blessing", "table"],
    ),
    Dua(
      id: 3,
      category: "Health & Illness",
      situation: "For Sickness or Fever (General Ruqyah)",
      arabic: "سورة الفاتحة (٧ مرات), سورة الإخلاص, سورة الفلق, سورة الناس",
      transliteration:
          "Suratul Fatihah (7 times), Suratul Ikhlas, Suratul Falaq, Suratun Nas.",
      translation:
          "Surah Al-Fatiha (7 times), Surah Al-Ikhlas, Surah Al-Falaq, Surah An-Nas.",
      guideline:
          "Recite Surah Al-Fatiha 7 times, and/or Surah Al-Ikhlas, Al-Falaq, and An-Nas 3 times, blowing gently over the sick person or over the painful area. This is a highly recommended form of Ruqyah (spiritual healing).",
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
    Dua(
      id: 9,
      category: "Protection & Safety",
      situation: "For Protection from Harm (Morning/Evening)",
      arabic:
          "بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ",
      transliteration:
          "Bismillahil-ladhi la yadurru ma'as-mihi shay-un fil-ardi wa la fis-sama-i wa huwas-sami'ul-'alim.",
      translation:
          "In the Name of Allah, with Whose Name nothing can cause harm on earth nor in the heavens, and He is the All-Hearing, the All-Knowing.",
      guideline:
          "Recite 3 times in the morning and 3 times in the evening. This Dua is a powerful shield against sudden affliction.",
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

// --- Category Icons Mapping (using Flutter's Icons) ---
Map<String, IconData> categoryIcons = {
  "Daily Essentials": Icons.wb_sunny_outlined,
  "Health & Illness": Icons.favorite_border,
  "Protection & Safety": Icons.shield_outlined,
  "Natural Phenomena": Icons.thunderstorm_outlined,
  "All": Icons.book_outlined,
};

// --- Main Flutter App ---
void main() {
  runApp(const DuaFinderApp());
}

class DuaFinderApp extends StatelessWidget {
  const DuaFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hafiz - Dua Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Define a custom ColorScheme using the desired green/teal palette
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF047857), // Emerald 700
          secondary: const Color(0xFF10b981), // Emerald 500 (Accent)
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          background: Colors.grey.shade50,
          surface: Colors.white,
          // Used a darker shade for the AppBar/PrimaryContainer
          primaryContainer: const Color(0xFF064e3b), // Emerald 900
        ),
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          // Use the darker shade for the AppBar background
          backgroundColor: Color(0xFF064e3b),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        // FIX 1: Using CardThemeData explicitly resolves the type error in newer Dart/Flutter versions.
        cardTheme: const CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          elevation: 6,
        ),
      ),
      home: const DuaFinderScreen(),
    );
  }
}

class DuaFinderScreen extends StatefulWidget {
  const DuaFinderScreen({super.key});

  @override
  State<DuaFinderScreen> createState() => _DuaFinderScreenState();
}

class _DuaFinderScreenState extends State<DuaFinderScreen> {
  String searchTerm = "";
  String activeCategory = "All";
  int? ttsLoadingId;
  int? playingDuaId;

  // LLM Suggestion State
  final TextEditingController _situationController = TextEditingController();
  String? generatedDua;
  bool isGenerating = false;
  String? generationError;

  // IMPORTANT: Replace this with your actual API key
  String apiKey = ""; // API key will be provided by the environment

  // --- API Call Functions (Dart Implementation) ---

  Future<Map<String, dynamic>> callGeminiWithBackoff(
    String url,
    Map<String, dynamic> payload, {
    int maxRetries = 5,
  }) async {
    for (int attempt = 0; attempt < maxRetries; attempt++) {
      try {
        final response = await http.post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        );

        if (response.statusCode == 429) {
          if (attempt < maxRetries - 1) {
            final delay = Duration(
              milliseconds:
                  (Duration.millisecondsPerSecond * (1 << attempt) +
                  (1000 * (attempt + 1))),
            );
            await Future.delayed(delay);
            continue;
          } else {
            throw Exception("Rate limit exceeded after multiple retries.");
          }
        }

        if (response.statusCode != 200) {
          throw Exception(
            "API call failed with status ${response.statusCode}: ${response.body}",
          );
        }

        return jsonDecode(response.body);
      } catch (error) {
        if (attempt == maxRetries - 1) {
          rethrow;
        }
        final delay = Duration(
          milliseconds:
              (Duration.millisecondsPerSecond * (1 << attempt) +
              (1000 * (attempt + 1))),
        );
        await Future.delayed(delay);
      }
    }
    throw Exception("API call failed after max retries.");
  }

  Future<void> generateDuaSuggestion() async {
    final situationPrompt = _situationController.text.trim();
    if (situationPrompt.isEmpty) return;

    setState(() {
      isGenerating = true;
      generatedDua = null;
      generationError = null;
    });

    const systemPrompt =
        "You are a knowledgeable Islamic guide and scholar named Hafiz. Analyze the user's specific situation or emotional state. Based on Islamic teachings, suggest a relevant Dua (Arabic supplication) or a practical act of remembrance (dhikr) or a relevant Qur'anic verse. Your response MUST be structured as a short title, the Arabic text (if applicable), the transliteration, the English meaning, and a brief, compassionate guidance paragraph. Use Google Search grounding to ensure accuracy and context. Do not include introductory or concluding remarks outside the structured content.";

    final userQuery =
        'My current situation is: "$situationPrompt". Please provide the most appropriate Islamic advice/Dua.';

    final payload = {
      'contents': [
        {
          'parts': [
            {'text': userQuery},
          ],
        },
      ],
      'tools': [
        {'google_search': {}},
      ],
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
    };

    String apiUrl =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=$apiKey";

    try {
      final result = await callGeminiWithBackoff(apiUrl, payload);
      final text =
          result['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
          "Failed to generate suggestion.";
      setState(() {
        generatedDua = text;
      });
    } catch (error) {
      print("LLM Generation Error: $error");
      setState(() {
        generationError =
            "Could not connect to Hafiz's spiritual knowledge base. Please try again. ($error)";
      });
    } finally {
      setState(() {
        isGenerating = false;
      });
    }
  }

  Future<void> playDuaRecitation(int duaId, String arabicText) async {
    setState(() {
      ttsLoadingId = duaId;
      playingDuaId = null;
    });

    final payload = {
      'contents': [
        {
          'parts': [
            {'text': "Recite the following Arabic text for Dua: $arabicText"},
          ],
        },
      ],
      'generationConfig': {
        'responseModalities': ["AUDIO"],
        'speechConfig': {
          'voiceConfig': {
            'prebuiltVoiceConfig': {'voiceName': "Kore"},
          },
        },
      },
      'model': "gemini-2.5-flash-preview-tts",
    };

    String apiUrl =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-tts:generateContent?key=$apiKey";

    try {
      final result = await callGeminiWithBackoff(apiUrl, payload);
      final audioData = processTtsResponse(result);

      // --- Audio Playback Simulation in Flutter Demo ---
      // In a real Flutter app, you would use a package like 'audioplayers':
      // AudioPlayer player = AudioPlayer();
      // await player.play(DeviceFileSource(path/to/wav/file));

      print(
        "TTS Audio Data Generated (Sample Rate: ${audioData.sampleRate}, PCM Size: ${audioData.pcmData.length} bytes).",
      );
      print("--- SIMULATION: Playing audio for Dua ID $duaId ---");

      // For this demo, we simulate playback duration
      setState(() {
        playingDuaId = duaId;
      });
      await Future.delayed(const Duration(seconds: 4));
    } catch (error) {
      print("TTS API Error: $error");
      // Use a Snackbar for non-intrusive message in Flutter
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to generate audio recitation. $error")),
      );
    } finally {
      setState(() {
        ttsLoadingId = null;
        playingDuaId = null; // Ensure the state resets after simulation
      });
    }
  }

  // --- Filtering Logic ---
  List<Dua> get filteredDuas {
    return Dua.initialList.where((dua) {
      final categoryMatch =
          activeCategory == "All" || dua.category == activeCategory;
      if (searchTerm.isEmpty) return categoryMatch;

      final normalizedSearchTerm = searchTerm.toLowerCase().trim();
      final searchMatch =
          dua.situation.toLowerCase().contains(normalizedSearchTerm) ||
          dua.guideline.toLowerCase().contains(normalizedSearchTerm) ||
          dua.keywords.any(
            (keyword) => keyword.toLowerCase().contains(normalizedSearchTerm),
          );

      return categoryMatch && searchMatch;
    }).toList();
  }

  // --- Flutter Widgets ---

  @override
  Widget build(BuildContext context) {
    final categories = [
      "All",
      ...Dua.initialList.map((d) => d.category).toSet().toList(),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text(
          'Hafiz - Dua Finder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 20),
                _buildGuidanceGenerator(),
                const SizedBox(height: 20),
                _buildCategoryNavigation(categories),
                const SizedBox(height: 20),
                _buildResultsHeader(),
                const SizedBox(height: 10),
                _buildDuaList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: (value) => setState(() => searchTerm = value),
      decoration: InputDecoration(
        hintText: 'Search by situation, keyword, or guidance...',
        prefixIcon: Icon(
          Icons.search,
          color: Theme.of(context).colorScheme.primary,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.teal.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  Widget _buildGuidanceGenerator() {
    return Card(
      elevation: 8,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.flash_on, color: Colors.amber.shade600),
                const SizedBox(width: 8),
                Text(
                  "Hafiz's Guidance Generator ✨",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              "Describe your specific situation and get a personalized spiritual suggestion.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _situationController,
                    decoration: InputDecoration(
                      hintText: "e.g., I'm overwhelmed by a big decision.",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    enabled: !isGenerating,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed:
                      isGenerating || _situationController.text.trim().isEmpty
                      ? null
                      : generateDuaSuggestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: isGenerating
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.message_outlined),
                ),
              ],
            ),
            if (generatedDua != null)
              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  border: Border(
                    left: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                      width: 4,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Hafiz Says:\n",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      TextSpan(
                        text: generatedDua!,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),
            if (generationError != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  generationError!,
                  style: TextStyle(color: Colors.red.shade700),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryNavigation(List<String> categories) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: categories.map((cat) {
          final isSelected = activeCategory == cat;
          final icon = categoryIcons[cat] ?? Icons.category_outlined;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              avatar: Icon(
                icon,
                size: 18,
                color: isSelected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
              ),
              label: Text(cat),
              selected: isSelected,
              selectedColor: Theme.of(context).colorScheme.primary,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    activeCategory = cat;
                    searchTerm = "";
                  });
                }
              },
              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.teal.shade300,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResultsHeader() {
    return Row(
      children: [
        Icon(
          categoryIcons[activeCategory] ?? Icons.book_outlined,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Text(
          "$activeCategory (${filteredDuas.length} Result${filteredDuas.length != 1 ? 's' : ''})",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildDuaList() {
    if (filteredDuas.isEmpty) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
              // Fix 3 was already applied (BorderStyle.solid)
              style: BorderStyle.solid,
            ),
          ),
          child: Column(
            children: [
              Text(
                'No duas found for "$searchTerm" in the $activeCategory category.',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Try a broader search term or select "All" categories.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredDuas.length,
      itemBuilder: (context, index) {
        return _buildDuaCard(filteredDuas[index]);
      },
    );
  }

  Widget _buildDuaCard(Dua dua) {
    final isPlaying = playingDuaId == dua.id;
    final isLoading = ttsLoadingId == dua.id;

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 6,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 4,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dua.situation,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    dua.category,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
            const Divider(height: 16, thickness: 1),
            // Arabic Text and Recitation Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    dua.arabic,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      // For proper Arabic display in Flutter, you often need the right font/locale settings
                      fontFamily:
                          'Noto Naskh Arabic', // Placeholder font family name
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: isLoading
                      ? null
                      : () => playDuaRecitation(dua.id, dua.arabic),
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isLoading
                          ? Colors.grey
                          : isPlaying
                          ? Colors.red.shade600
                          : Theme.of(context).colorScheme.primary,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Icon(Icons.volume_up, color: Colors.white, size: 24),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Transliteration
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Text(
                dua.transliteration,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.teal.shade800,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Translation
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(color: Colors.teal.shade300, width: 4),
                  ),
                ),
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  '"${dua.translation}"',
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Guidance
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "Guidance: ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  TextSpan(
                    text: dua.guideline,
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Keywords
            Text(
              "Keywords: ${dua.keywords.join(', ')}",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
