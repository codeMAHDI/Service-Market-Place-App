import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class TaskItem {
  final String title;
  var isCompleted = false.obs;

  TaskItem({required this.title, bool completed = false}) {
    isCompleted.value = completed;
  }
}

class WorkProgressController extends GetxController {
  final taskChecklist = <TaskItem>[
    TaskItem(title: 'Degrease stovetop and backsplash', completed: true),
    TaskItem(title: 'Sanitize all countertop surfaces', completed: true),
    TaskItem(title: 'Polish stainless steel appliances', completed: false),
    TaskItem(title: 'Mop tile floor with lemon scent', completed: false),
  ].obs;

  void toggleTask(int index) {
    taskChecklist[index].isCompleted.toggle();
  }

  void addPhoto(String type, int index) {
    Get.snackbar('Add Photo', 'Opening camera/gallery for $type photo #$index...',
        snackPosition: SnackPosition.BOTTOM);
  }

  void markAsCompleted() {
    Get.offAllNamed(AppRoutes.jobCompletedScreen);
  }
}
