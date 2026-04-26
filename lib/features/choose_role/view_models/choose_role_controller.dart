import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class ChooseRoleController extends GetxController {
  var selectedRole = ''.obs;

  void selectRole(String role) {
    selectedRole.value = role;
    
    // Save the selected role locally if needed
    // Get.find<LocalAuth>().saveRole(role);
    
    // Navigate to Auth Screen
    Get.toNamed(AppRoutes.authScreen);
  }
}
