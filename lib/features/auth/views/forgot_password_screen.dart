import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../view_models/auth_controller.dart';
import '../widgets/labeled_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Image.asset(
              AppImages.appLogo,
              height: 80,
              width: 80,
            ),
            const SizedBox(height: 60),
            const CustomText(
              text: 'FORGOT PASSWORD',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            const SizedBox(height: 16),
            const CustomText(
              text: "Enter your registered email or phone\nnumber and we'll send you a link to reset\nyour password.",
              textAlign: TextAlign.center,
              fontSize: 16,
              color: AppColors.greyShade,
            ),
            const SizedBox(height: 40),
            LabeledTextField(
              label: 'Email Address /Phone Number',
              hintText: 'Enter your email or phone',
              controller: controller.forgotPasswordEmailController,
              prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gery2),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.sendForgotPasswordLink,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const CustomText(
                  text: 'Send',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
            const SizedBox(height: 30),
            TextButton(
              onPressed: () => Get.back(),
              child: const CustomText(
                text: 'Back to Log in',
                fontSize: 16,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
