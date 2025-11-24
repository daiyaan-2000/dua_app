import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey;

  GeminiService({required this.apiKey});

  Future<Map<String, dynamic>> callWithBackoff(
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
}
