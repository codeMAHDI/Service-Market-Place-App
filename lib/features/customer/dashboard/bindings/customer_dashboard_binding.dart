import 'package:get/get.dart';
import '../view_models/customer_dashboard_controller.dart';
import '../../home/view_models/customer_home_controller.dart';
import '../../../chat/view_models/chat_controller.dart';
import '../../bookings/view_models/customer_bookings_controller.dart';

class CustomerDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerDashboardController>(() => CustomerDashboardController());
    Get.lazyPut<CustomerHomeController>(() => CustomerHomeController());
    Get.lazyPut<ChatController>(() => ChatController());
    Get.lazyPut<CustomerBookingsController>(() => CustomerBookingsController());
    // Add other controllers that are part of the dashboard tabs
  }
}
