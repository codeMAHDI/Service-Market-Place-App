import 'package:get/get.dart';
import '../view_models/service_rating_controller.dart';

class ServiceRatingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceRatingController>(() => ServiceRatingController());
  }
}
