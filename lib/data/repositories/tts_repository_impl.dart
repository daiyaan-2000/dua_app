import '../../core/utils/audio_utils.dart';
import '../../domain/repositories/tts_repository.dart';
import '../services/gemini_service.dart';

class TtsRepositoryImpl implements TtsRepository {
  final GeminiService service;

  TtsRepositoryImpl({required this.service});

  @override
  Future<void> playArabicTts(int duaId, String arabicText) async {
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

    final apiUrl =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-tts:generateContent?key=${service.apiKey}";

    final result = await service.callWithBackoff(apiUrl, payload);
    final audioData = processTtsResponse(result);

    // Demo simulation (replace with audioplayers later)
    print(
      "TTS generated for Dua ID $duaId (rate ${audioData.sampleRate}, bytes ${audioData.pcmData.length})",
    );
  }
}
