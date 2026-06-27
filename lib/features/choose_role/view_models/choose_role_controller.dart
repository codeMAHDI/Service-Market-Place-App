import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class ChooseRoleController extends GetxController {
  var selectedRole = ''.obs;

  void selectRole(String role) {
    selectedRole.value = role;

    Get.toNamed(AppRoutes.authScreen);
  }
}
