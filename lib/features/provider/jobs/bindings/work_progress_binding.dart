import 'package:get/get.dart';
import '../view_models/work_progress_controller.dart';

class WorkProgressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WorkProgressController>(() => WorkProgressController());
  }
}
