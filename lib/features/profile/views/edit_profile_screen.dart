import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'dart:io';
import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:service_market_place_app/features/profile/view_models/edit_profile_controller.dart';
import 'package:service_market_place_app/features/profile/view_models/profile_controller.dart';
import 'package:service_market_place_app/data/api/api_url.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';
import 'package:service_market_place_app/global_widgets/custom_button/custom_button.dart';
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());
    final profileController = Get.find<ProfileController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomRoyelAppbar(
        titleName: 'Edit Profile',
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: controller.pickImage,
                    child: Stack(
                      children: [
                        Obx(() {
                          var profile = profileController.profileModel.value;
                          ImageProvider imageProvider;
                          
                          if (controller.selectedImagePath.value.isNotEmpty) {
                            imageProvider = FileImage(File(controller.selectedImagePath.value));
                          } else if (profile?.photo != null && profile!.photo!.isNotEmpty) {
                            imageProvider = NetworkImage('${ApiUrl.imageUrl}${profile.photo}');
                          } else {
                            imageProvider = const NetworkImage('https://i.pravatar.cc/150?img=12');
                          }

                          return Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.primary, width: 2),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomText(
                    text: 'Tap to change photo',
                    fontSize: 14,
                    color: AppColors.black.withOpacity(0.6),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildFieldGroup('Name', 'Enter your name', controller.nameController),
            const SizedBox(height: 24),
            _buildFieldGroup('Date of Birth', 'YYYY-MM-DD', controller.dateOfBirthController),
            const SizedBox(height: 24),
            _buildFieldGroup('Country', 'Enter your country', controller.countryController),
            const SizedBox(height: 24),
            _buildFieldGroup('Phone number', 'Enter phone number', controller.phoneNumberController),
            const SizedBox(height: 40),
            Obx(() => controller.isUpdating.value
                ? const Center(child: CustomLoader())
                : CustomButton(
                    onTap: controller.updateProfile,
                    title: 'Save',
                    fillColor: AppColors.primary,
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldGroup(String label, String hint, TextEditingController fieldController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: fieldController,
          hintText: hint,
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
      ],
    );
  }
}
