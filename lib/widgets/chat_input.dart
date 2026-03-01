import 'package:ai_chatbot/controller/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController textController = TextEditingController();
  final ChatController controller = Get.find<ChatController>();

  ChatInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                autofocus: false,
                controller: textController,
                enabled: !controller.isLoading.value,
                textInputAction:
                    TextInputAction.send, // shows send key on mobile
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    controller.sendMessage(value.trim());
                    textController.clear();
                  }
                },
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Obx(() {
              return controller.isLoading.value
                  ? IconButton(
                      icon: const Icon(Icons.stop, color: Colors.red),
                      tooltip: 'Abort AI Generation',
                      onPressed: () {
                        controller.abortStreaming();
                      },
                    )
                  : const SizedBox.shrink();
            }),

            IconButton(
              icon: const Icon(Icons.send),
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                      final text = textController.text.trim();
                      if (text.isNotEmpty) {
                        controller.sendMessage(text);
                        textController.clear();
                      }
                    },
            ),
          ],
        ),
      ),
    );
  }
}
