import 'package:get/get.dart';
import '../view_models/provider_earnings_controller.dart';

class ProviderEarningsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderEarningsController>(() => ProviderEarningsController());
  }
}
