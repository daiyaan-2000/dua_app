import '../../domain/repositories/guidance_repository.dart';
import '../services/gemini_service.dart';

class GuidanceRepositoryImpl implements GuidanceRepository {
  final GeminiService service;

  GuidanceRepositoryImpl({required this.service});

  @override
  Future<String> generateSuggestion(String situationPrompt) async {
    const systemPrompt =
        "You are a knowledgeable Islamic guide and scholar named Hafiz. "
        "Analyze the user's specific situation. Suggest a relevant Dua, dhikr, "
        "or Qur'anic verse. Respond as: short title, Arabic (if any), transliteration, "
        "English meaning, brief guidance paragraph. No extra intro/outro.";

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

    final apiUrl =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=${service.apiKey}";

    final result = await service.callWithBackoff(apiUrl, payload);

    final text =
        result['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
        "Failed to generate suggestion.";

    return text;
  }
}
