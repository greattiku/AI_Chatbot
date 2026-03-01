import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AgentService {
  final String _invokeUrl = dotenv.env['NEXT_PUBLIC_AGENT_URL'] ?? '';

  final String _streamUrl =
      dotenv.env['NEXT_PUBLIC_AGENT_URL']?.replaceAll('/invoke', '/stream') ??
      '';

  /// ----------------------------
  /// NORMAL INVOKE (NON-STREAMING)
  /// ----------------------------
  Future<String> sendMessage(String input) async {
    print("im here");
    if (_invokeUrl.isEmpty) {
      return "Invoke URL not configured";
    }
    try {
      print("and here");

      final response = await http.post(
        Uri.parse(_invokeUrl),
        headers: {"Content-Type": "application/json"},
        body:
            '''
{ "messages": [
    { "role": "user", "content": "$input" }
  ]
}
''',
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List<dynamic>? messages = data["output"]?["messages"];

        if (messages == null || messages.isEmpty) return "No messages";

        final aiMessages = messages.where((m) => m["type"] == "ai").toList();

        if (aiMessages.isEmpty) return "No AI response";

        final lastAiContent = aiMessages.last["content"] ?? "Empty";

        print("AI Response: $lastAiContent");

        return lastAiContent;
      } else {
        return "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      return "Connection Error: $e";
    }
  }

  Stream<String> streamMessage(String input) async* {
    final request = http.Request("POST", Uri.parse(_streamUrl))
      ..headers["Content-Type"] = "application/json"
      ..body = jsonEncode({
        "messages": [
          {"role": "user", "content": input},
        ],
      });

    final response = await request.send();

    if (response.statusCode != 200) {
      throw Exception("Streaming failed: ${response.statusCode}");
    }

    // Decode byte stream into text
    final stream = response.stream.transform(utf8.decoder);

    await for (final chunk in stream) {
      // Clean possible SSE format
      final lines = chunk.split("\n");

      for (var line in lines) {
        line = line.trim();

        if (line.isEmpty) continue;

        // Remove "data:" if present (SSE format)
        if (line.startsWith("data:")) {
          line = line.replaceFirst("data:", "").trim();
        }

        // Skip done signal
        if (line == "[DONE]") continue;

        yield line;
      }
    }
  }
}
