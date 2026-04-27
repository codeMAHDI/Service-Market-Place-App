import 'package:get/get.dart';

class ProviderHomeController extends GetxController {
  // Toggle for availability
  var isAvailable = true.obs;

  void toggleAvailability(bool value) {
    isAvailable.value = value;
  }
}
