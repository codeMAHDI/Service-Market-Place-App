import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../../../core/app_routes/app_routes.dart';
import '../view_models/auth_controller.dart';
import '../../../global_widgets/custom_text/custom_text.dart';
import 'package:service_market_place_app/global_widgets/custom_pin_code/custom_pin_code.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';
import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';

class VerifyOtpScreen extends StatelessWidget {
  const VerifyOtpScreen({super.key});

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
              text: 'VERIFY OTP',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            const SizedBox(height: 16),
            const CustomText(
              text: "Enter the 6-digit code sent to your email address.",
              textAlign: TextAlign.center,
              fontSize: 14,
              maxLines: 4,
              color: AppColors.greyShade,
            ),
            const SizedBox(height: 40),

            // OTP Fields
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: CustomPinCode(
                length: 6,
                activeColor: AppColors.primary,
                onChanged: (val) => controller.currentOtp.value = val,
              ),
            ),

            const SizedBox(height: 25),
            Obx(() => controller.isVerifyingOtp.value
                ? const Center(child: CustomLoader())
                : SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: controller.verifyOtp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: const CustomText(
                        text: 'Verify',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  )),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                // Clear the OTP value safely
                controller.currentOtp.value = '';
                // Pop until AuthScreen
                Get.until((route) => route.settings.name == AppRoutes.authScreen);
              },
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
