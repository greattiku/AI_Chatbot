import 'dart:async';
import 'package:get/get.dart';
import '../services/agent_service.dart';

class ChatController extends GetxController {
  final AgentService agentService = AgentService();

  var messages =
      <Map<String, String>>[].obs; // {'role': 'user'/'ai', 'content': '...'}
  var isLoading = false.obs;

  /// Send user message and get AI response
  void sendMessage(String userInput) async {
    // Add user message to chat
    messages.add({'role': 'user', 'content': userInput});
    isLoading.value = true;

    try {
      final fullAiResponse = await agentService.sendMessage(userInput);

      // Simulate streaming effect
      await simulateStreaming(fullAiResponse);
    } catch (e) {
      messages.add({'role': 'ai', 'content': 'Error: $e'});
    } finally {
      isLoading.value = false;
    }
  }

  // /// Simulate typing/streaming
  //   Future<void> simulateStreaming(String fullMessage) async {
  //     const int chunkSize = 20; // characters per chunk
  //     String current = '';

  //     for (int i = 0; i < fullMessage.length; i += chunkSize) {
  //       int end = (i + chunkSize < fullMessage.length) ? i + chunkSize : fullMessage.length;
  //       current += fullMessage.substring(i, end);

  //       // Add/update the last AI message in messages list
  //       if (messages.isEmpty || messages.last['role'] != 'ai') {
  //         messages.add({'role': 'ai', 'content': current});
  //       } else {
  //         messages[messages.length - 1] = {'role': 'ai', 'content': current};
  //       }

  //       await Future.delayed(const Duration(milliseconds: 50)); // delay per chunk
  //     }

  // }

  bool _isAborted = false;

  /// Simulate typing/streaming (abortable)
  Future<void> simulateStreaming(String fullMessage) async {
    const int chunkSize = 20; // characters per chunk
    String current = '';
    _isAborted = false; // reset abort flag at start

    for (int i = 0; i < fullMessage.length; i += chunkSize) {
      if (_isAborted) break; // exit immediately if aborted

      int end = (i + chunkSize < fullMessage.length)
          ? i + chunkSize
          : fullMessage.length;
      current += fullMessage.substring(i, end);

      // Add/update the last AI message in messages list
      if (messages.isEmpty || messages.last['role'] != 'ai') {
        messages.add({'role': 'ai', 'content': current});
      } else {
        messages[messages.length - 1] = {'role': 'ai', 'content': current};
      }

      await Future.delayed(const Duration(milliseconds: 50)); // delay per chunk
    }
  }

  /// Call this when user presses Abort
  void abortStreaming() {
    _isAborted = true;
    isLoading.value = false;
  }
}
