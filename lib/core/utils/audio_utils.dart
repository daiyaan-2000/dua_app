import 'dart:convert';

List<int> base64ToBytes(String base64) {
  return base64Decode(base64);
}

class AudioData {
  final List<int> pcmData;
  final int sampleRate;

  AudioData(this.pcmData, this.sampleRate);
}

AudioData processTtsResponse(Map<String, dynamic> result) {
  final candidates = result['candidates'];
  if (candidates == null || candidates is! List || candidates.isEmpty) {
    throw Exception("No candidates in TTS response.");
  }

  final content = candidates[0]['content'];
  final parts = content?['parts'];
  if (parts == null || parts is! List || parts.isEmpty) {
    throw Exception("No parts in TTS response.");
  }

  final inlineData = parts[0]['inlineData'];
  final audioData = inlineData?['data'];
  final mimeType = inlineData?['mimeType'];

  if (audioData != null &&
      mimeType != null &&
      mimeType is String &&
      mimeType.startsWith("audio/L16")) {
    final RegExp rateRegex = RegExp(r'rate=(\d+)');
    final match = rateRegex.firstMatch(mimeType);
    final sampleRate = match != null ? int.parse(match.group(1)!) : 16000;

    final pcmData = base64ToBytes(audioData);
    return AudioData(pcmData, sampleRate);
  }

  throw Exception("Invalid audio format or missing data.");
}
