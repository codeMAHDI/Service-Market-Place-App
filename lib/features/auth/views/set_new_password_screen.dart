import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../view_models/auth_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';

class SetNewPasswordScreen extends StatelessWidget {
  const SetNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomRoyelAppbar(
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Image.asset(
              AppImages.appLogo,
              height: 70,
              width: 70,
            ),
            const SizedBox(height: 80),
            const CustomText(
              text: 'SET A NEW PASSWORD',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            const SizedBox(height: 40),
            const Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: 'New Password',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black_04,
              ),
            ),
            const SizedBox(height: 8),
            CustomTextField(
              textEditingController: controller.newPasswordController,
              hintText: 'Enter your password',
              hintStyle: const TextStyle(fontSize: 14, color: AppColors.gery2),
              isPassword: true,
              prefixIcon: const Icon(
                  Icons.lock_outline, color: AppColors.gery2, size: 20),
              fillColor: AppColors.white,
              fieldBorderColor: AppColors.gery2.withOpacity(0.3),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: 'Confirm New Password',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black_04,
              ),
            ),
            const SizedBox(height: 8),
            CustomTextField(
              textEditingController: controller.confirmNewPasswordController,
              hintText: 'Enter your password',
              hintStyle: const TextStyle(fontSize: 14, color: AppColors.gery2),
              isPassword: true,
              prefixIcon: const Icon(
                  Icons.lock_outline, color: AppColors.gery2, size: 20),
              fillColor: AppColors.white,
              fieldBorderColor: AppColors.gery2.withOpacity(0.3),
            ),
            const SizedBox(height: 40),
            Obx(() => controller.isResettingPassword.value
                ? const Center(child: CustomLoader())
                : SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: controller.setNewPassword,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: const CustomText(
                        text: 'Update Password',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
