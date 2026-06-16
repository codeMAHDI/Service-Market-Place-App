import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:service_market_place_app/features/profile/view_models/change_password_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';
import 'package:service_market_place_app/global_widgets/custom_button/custom_button.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  Widget build(BuildContext context) {
    final controller = Get.put(ChangePasswordController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomRoyelAppbar(
        titleName: 'Change Password',
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            _buildFieldGroup('Current Password', controller.oldPasswordController),
            const SizedBox(height: 24),
            _buildFieldGroup('New Password', controller.newPasswordController),
            const SizedBox(height: 24),
            _buildFieldGroup('Confirm Password', controller.confirmPasswordController),
            const SizedBox(height: 60),
            Obx(() => controller.isChanging.value
                ? const Center(child: CustomLoader())
                : CustomButton(
                    onTap: controller.changePassword,
                    title: 'Update Password',
                    fillColor: AppColors.primary,
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldGroup(String label, TextEditingController fieldController) {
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
          hintText: '********',
          isPassword: true,
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
      ],
    );
  }
}
