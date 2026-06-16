import 'package:flutter/material.dart';
import 'package:service_market_place_app/global_widgets/custom_button/custom_button.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/auth_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          text: 'Email Address',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.loginEmailController,
          hintText: 'Enter your email',
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gery2,size: 20,),
          keyboardType: TextInputType.emailAddress,
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 20),
        const CustomText(
          text: 'Password',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.loginPasswordController,
          hintText: 'Enter your password',
          isPassword: true,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2),
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: controller.forgotPassword,
            child: const CustomText(
              text: 'Forgot Password?',
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(() => controller.isLoggingIn.value
            ? const Center(child: CustomLoader())
            : CustomButton(
  onTap: controller.login,
  title: 'Login',
  fillColor: AppColors.primary,
)),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(
              text: "Don't have an account? ",
              color: AppColors.greyShade,
              fontSize: 16,
            ),
            GestureDetector(
              onTap: () => controller.toggleAuthView(false),
              child: const CustomText(
                text: 'Register',
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
