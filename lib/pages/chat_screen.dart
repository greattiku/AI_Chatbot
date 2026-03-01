import 'package:ai_chatbot/controller/chat_controller.dart';
import 'package:ai_chatbot/models/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatelessWidget {
  final ScrollController _scrollController = ScrollController();
  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController controller = Get.find<ChatController>();
    void scrollToBottom() {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(
          _scrollController.position.maxScrollExtent,
          // duration: const Duration(milliseconds: 300),
          // curve: Curves.easeOut,
        );
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('AI Chat')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                scrollToBottom();
              });
              return ListView.builder(
                padding: const EdgeInsets.all(8),
                controller: _scrollController,
                itemCount:
                    controller.messages.length +
                    (controller.isLoading.value
                        ? 1
                        : 0), // add typing indicator
                itemBuilder: (context, index) {
                  if (index < controller.messages.length) {
                    final msg = controller.messages[index];
                    final chatMsg = ChatMessage(
                      id: DateTime.now().millisecondsSinceEpoch
                          .toString(), // unique id
                      role: msg['role'] == 'user'
                          ? MessageRole.user
                          : MessageRole.assistant,
                      content: msg['content'] ?? '',
                    );
                    return MessageBubble(message: chatMsg);
                  } else {
                    return const Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: TypingIndicator(),
                      ),
                    );
                  }
                },
              );
            }),
          ),
          ChatInput(),
        ],
      ),
    );
  }
}
