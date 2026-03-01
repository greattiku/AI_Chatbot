import 'package:ai_chatbot/controller/chat_controller.dart';
import 'package:ai_chatbot/services/agent_service.dart';
import 'package:get/get.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AgentService>(() => AgentService());
    Get.lazyPut<ChatController>(() => ChatController(), fenix: true);
  }
}
