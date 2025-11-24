import 'package:flutter/material.dart';
import '../../core/constants/category_icons.dart';
import '../../domain/entities/dua.dart';
import '../../data/repositories/dua_repository_impl.dart';
import '../../data/repositories/guidance_repository_impl.dart';
import '../../data/repositories/tts_repository_impl.dart';
import '../../data/services/gemini_service.dart';
import '../widgets/category_navigation.dart';
import '../widgets/dua_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/guidance_generator_card.dart';
import '../widgets/results_header.dart';
import '../widgets/search_bar.dart';

class DuaFinderScreen extends StatefulWidget {
  const DuaFinderScreen({super.key});

  @override
  State<DuaFinderScreen> createState() {
    return _DuaFinderScreenState();
  }
}

class _DuaFinderScreenState extends State<DuaFinderScreen> {
  final DuaRepositoryImpl duaRepo = DuaRepositoryImpl();

  // Put your real key here later
  final GeminiService geminiService = GeminiService(apiKey: "");
  late GuidanceRepositoryImpl guidanceRepo;
  late TtsRepositoryImpl ttsRepo;

  String searchTerm = "";
  String activeCategory = "All";
  int? ttsLoadingId;
  int? playingDuaId;

  final TextEditingController situationController = TextEditingController();
  String? generatedDua;
  bool isGenerating = false;
  String? generationError;

  @override
  void initState() {
    super.initState();
    guidanceRepo = GuidanceRepositoryImpl(service: geminiService);
    ttsRepo = TtsRepositoryImpl(service: geminiService);
  }

  List<Dua> get filteredDuas {
    final List<Dua> all = duaRepo.getAllDuas();
    final List<Dua> result = [];

    for (int i = 0; i < all.length; i++) {
      final Dua dua = all[i];

      final bool categoryMatch =
          activeCategory == "All" || dua.category == activeCategory;

      if (!categoryMatch) {
        continue;
      }

      if (searchTerm.trim().isEmpty) {
        result.add(dua);
        continue;
      }

      final String normalized = searchTerm.toLowerCase().trim();

      final bool matchesSituation = dua.situation.toLowerCase().contains(
        normalized,
      );
      final bool matchesGuideline = dua.guideline.toLowerCase().contains(
        normalized,
      );

      bool matchesKeywords = false;
      for (int k = 0; k < dua.keywords.length; k++) {
        if (dua.keywords[k].toLowerCase().contains(normalized)) {
          matchesKeywords = true;
          break;
        }
      }

      if (matchesSituation || matchesGuideline || matchesKeywords) {
        result.add(dua);
      }
    }

    return result;
  }

  Future<void> generateSuggestion() async {
    final String prompt = situationController.text.trim();
    if (prompt.isEmpty) {
      return;
    }

    setState(() {
      isGenerating = true;
      generatedDua = null;
      generationError = null;
    });

    try {
      final String text = await guidanceRepo.generateSuggestion(prompt);
      setState(() {
        generatedDua = text;
      });
    } catch (e) {
      setState(() {
        generationError =
            "Could not connect to Hafiz's spiritual knowledge base. Please try again. ($e)";
      });
    } finally {
      setState(() {
        isGenerating = false;
      });
    }
  }

  Future<void> playRecitation(int duaId, String arabicText) async {
    setState(() {
      ttsLoadingId = duaId;
      playingDuaId = null;
    });

    try {
      await ttsRepo.playArabicTts(duaId, arabicText);

      setState(() {
        playingDuaId = duaId;
      });

      await Future.delayed(const Duration(seconds: 4));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to generate audio recitation. $e")),
      );
    } finally {
      setState(() {
        ttsLoadingId = null;
        playingDuaId = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = duaRepo.getAllCategories();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hafiz - Dua Finder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SearchBarWidget(
                  onChanged: (val) {
                    setState(() {
                      searchTerm = val;
                    });
                  },
                ),
                const SizedBox(height: 20),

                GuidanceGeneratorCard(
                  controller: situationController,
                  isGenerating: isGenerating,
                  generatedDua: generatedDua,
                  errorText: generationError,
                  onGenerate: generateSuggestion,
                ),
                const SizedBox(height: 20),

                CategoryNavigation(
                  categories: categories,
                  activeCategory: activeCategory,
                  onSelected: (cat) {
                    setState(() {
                      activeCategory = cat;
                      searchTerm = "";
                    });
                  },
                ),
                const SizedBox(height: 20),

                ResultsHeader(
                  activeCategory: activeCategory,
                  count: filteredDuas.length,
                  icon: categoryIcons[activeCategory] ?? Icons.book_outlined,
                ),
                const SizedBox(height: 10),

                filteredDuas.isEmpty
                    ? EmptyStateWidget(
                        searchTerm: searchTerm,
                        activeCategory: activeCategory,
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredDuas.length,
                        itemBuilder: (context, index) {
                          final Dua dua = filteredDuas[index];
                          return DuaCardWidget(
                            dua: dua,
                            isLoading: ttsLoadingId == dua.id,
                            isPlaying: playingDuaId == dua.id,
                            onPlay: playRecitation,
                          );
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
