import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class CleanerProfileSetupController extends GetxController {
  var photoPath = ''.obs;
  var nidPath = ''.obs;
  final experienceController = TextEditingController();

  var selectedSkills = <String>[].obs;
  var isConfirmed = false.obs;

  final List<String> allSkills = [
    'home cleaning',
    'office',
    'deep cleaning',
    'sanitization',
    'carpet wash',
  ];

  void toggleSkill(String skill) {
    if (selectedSkills.contains(skill)) {
      selectedSkills.remove(skill);
    } else {
      selectedSkills.add(skill);
    }
  }

  void completeSetup() {
    if (!isConfirmed.value) {
      Get.snackbar('Validation', 'Please confirm the information provided is accurate.');
      return;
    }
    // Proceed to the provider dashboard
    Get.offAllNamed(AppRoutes.providerDashboardScreen);
  }

  @override
  void onClose() {
    experienceController.dispose();
    super.onClose();
  }
}
