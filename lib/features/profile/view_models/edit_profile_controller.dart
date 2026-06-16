import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:service_market_place_app/data/api/api_client.dart';
import 'package:service_market_place_app/data/api/api_url.dart';
import 'package:service_market_place_app/features/profile/view_models/profile_controller.dart';
import '../../../utils/helper/ToastMsg/toast_message.dart';

class EditProfileController extends GetxController {
  final nameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final countryController = TextEditingController();
  final phoneNumberController = TextEditingController();

  var isUpdating = false.obs;
  var selectedImagePath = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _populateInitialData();
  }

  void _populateInitialData() {
    if (Get.isRegistered<ProfileController>()) {
      var profile = Get.find<ProfileController>().profileModel.value;
      if (profile != null) {
        nameController.text = profile.name ?? '';
        dateOfBirthController.text = profile.dateOfBirth ?? '';
        countryController.text = profile.country ?? '';
        phoneNumberController.text = profile.phoneNumber ?? '';
      }
    }
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImagePath.value = image.path;
    }
  }

  Future<void> updateProfile() async {
    isUpdating.value = true;
    try {
      Map<String, String> dataBody = {
        "name": nameController.text.trim(),
        "country": countryController.text.trim(),
        "dateOfBirth": dateOfBirthController.text.trim(),
        "phoneNumber": phoneNumberController.text.trim(),
      };

      Map<String, String> fields = {
        "data": jsonEncode(dataBody)
      };

      List<MultipartBody> multipartBody = [];
      if (selectedImagePath.value.isNotEmpty) {
        multipartBody.add(MultipartBody('photo', File(selectedImagePath.value)));
      }

      var response = await ApiClient.patchMultipartData(
        ApiUrl.updateProfile,
        fields,
        multipartBody: multipartBody,
      );

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['data']?['message'] ?? jsonResponse['message'] ?? "Profile updated successfully";
        showCustomSnackBar(successMsg, isError: false);

        // Refresh profile data
        if (Get.isRegistered<ProfileController>()) {
          Get.find<ProfileController>().getProfile();
        }

        Get.back(); // Go back to profile screen
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to update profile";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error updating profile: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isUpdating.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    dateOfBirthController.dispose();
    countryController.dispose();
    phoneNumberController.dispose();
    super.onClose();
  }
}
