import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'package:service_market_place_app/features/chat/view_models/chat_controller.dart';

import '../../../chat/models/chat_model.dart';

class ChecklistItem {
  final String title;
  final bool isCompleted;

  ChecklistItem({required this.title, required this.isCompleted});
}

class JobDetailsController extends GetxController {
  // Mock Checklist
  final List<ChecklistItem> checklist = [
    ChecklistItem(title: 'Standard 4-bedroom dusting', isCompleted: true),
    ChecklistItem(title: 'Kitchen deep sanitization', isCompleted: true),
    ChecklistItem(title: 'Waste disposal & recycling', isCompleted: true),
    ChecklistItem(title: 'Patio sweeping (Optional)', isCompleted: false),
  ];

  void contactCustomer() {
    Get.toNamed(
      AppRoutes.chatDetailsScreen,
      arguments: ChatConversation(
        id: '5',
        name: 'Elena Richardson',
        lastMessage: 'I need help with my kitchen.',
        time: 'Now',
        avatar: 'https://i.pravatar.cc/150?img=5',
        isOnline: true,
      ),
    );
  }

  void acceptJob() {
    Get.toNamed(AppRoutes.workProgressScreen);
  }

  void declineJob() {
    Get.snackbar('Job Declined', 'You have declined the job.',
        snackPosition: SnackPosition.BOTTOM);
    Get.back();
  }
}
