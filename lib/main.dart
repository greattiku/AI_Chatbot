import 'package:ai_chatbot/bindings/chat_binndings.dart';
import 'package:ai_chatbot/pages/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Agent Chat',
      initialBinding: ChatBinding(),
      home: ChatScreen(),
    );
  }
}



// Next step upgrades:

// Abort generation with http.Client

// Copy-to-clipboard button for code blocks

// Animated typing dots

// Message timestamps

// Retry button on failure