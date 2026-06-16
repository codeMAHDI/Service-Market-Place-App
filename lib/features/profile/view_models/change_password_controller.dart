import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/data/api/api_client.dart';
import 'package:service_market_place_app/data/api/api_url.dart';

import '../../../utils/helper/ToastMsg/toast_message.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isChanging = false.obs;

  Future<void> changePassword() async {
    String oldPassword = oldPasswordController.text.trim();
    String newPassword = newPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (oldPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      showCustomSnackBar("All fields are required", isError: true);
      return;
    }

    if (newPassword.length < 6) {
      showCustomSnackBar("New password must be at least 6 characters", isError: true);
      return;
    }

    if (newPassword != confirmPassword) {
      showCustomSnackBar("New passwords do not match", isError: true);
      return;
    }

    isChanging.value = true;
    try {
      Map<String, String> body = {
        "newPassword": newPassword,
        "oldPassword": oldPassword,
      };

      var response = await ApiClient.patchData(
        ApiUrl.changePassword,
        jsonEncode(body),
      );

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['data']?['message'] ?? jsonResponse['message'] ?? "Password updated successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        oldPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();

        Get.back();
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to change password";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error changing password: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isChanging.value = false;
    }
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
