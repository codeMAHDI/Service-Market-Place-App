import 'package:get/get.dart';
import '../view_models/provider_home_controller.dart';
import '../../earnings/view_models/provider_earnings_controller.dart';
import '../../../chat/view_models/chat_controller.dart';

class ProviderHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderHomeController>(() => ProviderHomeController());
    Get.lazyPut<ProviderEarningsController>(() => ProviderEarningsController());
    Get.lazyPut<ChatController>(() => ChatController());
  }
}
