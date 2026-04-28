import 'package:get/get.dart';
import '../view_models/choose_role_controller.dart';

class ChooseRoleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseRoleController>(() => ChooseRoleController());
  }
}
