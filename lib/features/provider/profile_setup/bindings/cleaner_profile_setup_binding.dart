import 'package:get/get.dart';
import '../view_models/cleaner_profile_setup_controller.dart';

class CleanerProfileSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CleanerProfileSetupController>(() => CleanerProfileSetupController());
  }
}
