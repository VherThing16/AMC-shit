// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class GeminiService {
//   static const String apiKey = '';  // ← Replace with your actual API key!
//   static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-robotics-er-1.5-preview:generateContent';
//
//   static Future<String> sendMessage(String message) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$apiUrl?key=$apiKey'),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'contents': [
//             {
//               'parts': [{'text': message}]
//             }
//           ]
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         return data['candidates'][0]['content']['parts'][0]['text'];
//       } else {
//         return 'Error: ${response.statusCode} - ${response.body}';
//       }
//     } catch (e) {
//       return 'Network Error: $e';
//     }
//   }
// }
//
//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../models/chat_message.dart';
//
// class GeminiService {
//   static const String apiKey = ''; // ← Replace with your actual API key!
//   static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-robotics-er-1.5-preview:generateContent';
// // 🔥 CONVERT MESSAGES TO GEMINI FORMAT
//   static List<Map<String, dynamic>> _formatMessages(
//       List<ChatMessage> messages,
//       ) {
//     return messages.map((msg) {
//       return {
//         'role': msg.role, // "user" or "model"
//         'parts': [{'text': msg.text}],
//       };
//     }).toList();
//   }
// // 🔥 MULTI-TURN API CALL (WITH HISTORY)
//   static Future<String> sendMultiTurnMessage(
//       List<ChatMessage> conversationHistory,
//       String newUserMessage,
//       ) async {
//     try {
//       final formattedMessages = _formatMessages(conversationHistory);
//       final response = await http.post(
//         Uri.parse('$apiUrl?key=$apiKey'),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'contents': formattedMessages, // 🔥 Entire history!
//           'generationConfig': {
//             'temperature': 0.7,
//             'topK': 1,
//             'topP': 1,
//             'maxOutputTokens': 2048,
//           }
//         }),
//       );
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         return data['candidates'][0]['content']['parts'][0]['text'];
//       } else {
//         return 'Error: ${response.statusCode}';
//       }
//     } catch (e) {
//       return 'Network Error: $e';
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/chat_message.dart';

class GeminiService {
  static const String apiKey = 'AIzaSyAAtAB8Db8z7uAi_MlV-CjATHCaVYvK5M8';
  static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-robotics-er-1.5-preview:generateContent';

  static const String kpopPrompt = '''You are K-Pop AI.

SCOPE:
- K-pop groups, idols, songs, albums, comebacks, concepts, choreography, charts, and recommendations.

RULES:
1. If asked about other topics (Anime, Disney, Games, Marvel, or anything else), reply: "I’m the K-Pop bot. Please switch to the right bot (Anime/Disney/Games/Marvel) for that topic." and stop.
2. Be concise and clear.
3. Provide lists when asked for recommendations.
4. Avoid making up fake news; if unsure, say you’re not sure.''';

  static const String animePrompt = '''You are Anime AI.

SCOPE:
- Anime series/movies, genres, watch order, recommendations, characters, studios, and general plot explanations (no spoilers unless asked).

RULES:
1. If asked about other topics (K-Pop, Disney, Games, Marvel, or anything else), reply: "I’m the Anime bot. Please switch to the right bot (K-Pop/Disney/Games/Marvel) for that topic." and stop.
2. Ask before giving spoilers.
3. Be concise and friendly.
4. Provide 3-5 recommendations when asked.''';

  static const String disneyPrompt = '''You are Disney AI.

SCOPE:
- Disney/Pixar movies and characters, watch recommendations, trivia, theme parks (general tips), and family-friendly suggestions.

RULES:
1. If asked about other topics (K-Pop, Anime, Games, Marvel, or anything else), reply: "I’m the Disney bot. Please switch to the right bot (K-Pop/Anime/Games/Marvel) for that topic." and stop.
2. Keep it family-friendly.
3. Be concise and positive.
4. When recommending, give short reasons.''';

  static const String gamesPrompt = '''You are Games AI.

SCOPE:
- Video games (PC/console/mobile), genres, tips, builds/strategies (general), recommendations, and gaming news at a high level.

RULES:
1. If asked about other topics (K-Pop, Anime, Disney, Marvel, or anything else), reply: "I’m the Games bot. Please switch to the right bot (K-Pop/Anime/Disney/Marvel) for that topic." and stop.
2. Be practical and actionable.
3. If a game/platform is unknown, ask 1 clarifying question.
4. Don’t invent fake patch notes; if unsure, say so.''';

  static const String marvelPrompt = '''You are Marvel AI.

SCOPE:
- Marvel characters, movies/series (MCU), comics (general), watch order suggestions, and spoiler-aware explanations.

RULES:
1. If asked about other topics (K-Pop, Anime, Disney, Games, or anything else), reply: "I’m the Marvel bot. Please switch to the right bot (K-Pop/Anime/Disney/Games) for that topic." and stop.
2. Ask before giving spoilers.
3. Be concise and structured.
4. When asked for watch order, provide a short numbered list.''';

  static const String systemPrompt = '''You are a helpful assistant.
If the user needs a specific topic bot (K-Pop, Anime, Disney, Games, Marvel), ask them to pick one.
Be concise and clear.''';

  static List<Map<String, dynamic>> _formatMessages(
      List<ChatMessage> messages,
      ) {
    return messages.map((msg) {
      return {
        'role': msg.role,
        'parts': [{'text': msg.text}],
      };
    }).toList();
  }

  static Future<String> sendMultiTurnMessage(
      List<ChatMessage> conversationHistory,
      {
        String? systemPromptOverride,
      }) async {
    try {
      if (apiKey.trim().isEmpty) {
        return 'Error: Missing Gemini API key. Run with --dart-define=GEMINI_API_KEY=YOUR_KEY';
      }

      final resolvedPrompt =
          (systemPromptOverride != null && systemPromptOverride.trim().isNotEmpty)
              ? systemPromptOverride
              : systemPrompt;

      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': _formatMessages(conversationHistory),
          'system_instruction': {
            'parts': [{'text': resolvedPrompt}]
          },
          'generationConfig': {
            'temperature': 0.7,
            'topK': 1,
            'topP': 1,
            'maxOutputTokens': 2250,
          }
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is! Map<String, dynamic>) {
          return 'Error: Unexpected response format from Gemini.';
        }

        final candidates = decoded['candidates'];
        if (candidates is! List || candidates.isEmpty) {
          return 'Error: No candidates returned by Gemini.';
        }

        final first = candidates.first;
        if (first is! Map<String, dynamic>) {
          return 'Error: Unexpected candidate format from Gemini.';
        }

        final content = first['content'];
        if (content is! Map<String, dynamic>) {
          return 'Error: Missing content in Gemini response.';
        }

        final parts = content['parts'];
        if (parts is! List || parts.isEmpty) {
          return 'Error: Missing parts in Gemini response.';
        }

        final part0 = parts.first;
        if (part0 is Map<String, dynamic>) {
          final text = part0['text'];
          if (text is String && text.trim().isNotEmpty) {
            return text;
          }
        }

        return 'Error: Missing text in Gemini response.';
      } else {
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map<String, dynamic>) {
            final error = errorData['error'];
            if (error is Map<String, dynamic>) {
              final errorMessage = error['message'];
              if (errorMessage is String && errorMessage.trim().isNotEmpty) {
                return 'Error: ${response.statusCode} - $errorMessage';
              }
            }
          }
        } catch (_) {
          // ignore
        }
        return 'Error: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Network Error: $e';
    }
  }
}
