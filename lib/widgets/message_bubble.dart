import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == MessageRole.user;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () {
          if (message.content.isNotEmpty) {
            Clipboard.setData(ClipboardData(text: message.content));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Copied to clipboard')),
            );
          }
        },
        child: Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isUser ? Colors.blue : Colors.white, //Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
          ),
          child: MarkdownBody(
            data: message.content,
            selectable: true,
            styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))
                .copyWith(
                  p: TextStyle(color: isUser ? Colors.white : Colors.black),
                  h1: TextStyle(color: isUser ? Colors.white : Colors.black),
                  h2: TextStyle(color: isUser ? Colors.white : Colors.black),
                  h3: TextStyle(color: isUser ? Colors.white : Colors.black),
                  code: TextStyle(color: isUser ? Colors.white : Colors.black),
                  codeblockDecoration: BoxDecoration(
                    color: isUser ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
          ),
          // MarkdownBody(
          //   data: message.content,
          //   selectable: true,
          //   styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context))
          //       .copyWith(
          //         codeblockDecoration: BoxDecoration(
          //           color: Colors.black12,
          //           borderRadius: BorderRadius.circular(6),
          //         ),
          //       ),
          // ),
        ),
      ),
    );
  }
}
