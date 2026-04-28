import 'package:get/get.dart';
import '../view_models/provider_home_controller.dart';

class ProviderHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderHomeController>(() => ProviderHomeController());
  }
}
