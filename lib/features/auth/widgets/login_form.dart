import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_icons/app_icons.dart';
import '../view_models/auth_controller.dart';
import 'labeled_text_field.dart';
import 'social_auth_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledTextField(
          label: 'Email Address',
          hintText: 'Enter your email',
          controller: controller.loginEmailController,
          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gery2),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        LabeledTextField(
          label: 'Password',
          hintText: 'Enter your password',
          controller: controller.loginPasswordController,
          isPassword: true,
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: controller.forgotPassword,
            child: const Text(
              'Forgot Password?',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: controller.login,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Login',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.gery2.withOpacity(0.3))),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'or continue with',
                style: TextStyle(color: AppColors.greyShade),
              ),
            ),
            Expanded(child: Divider(color: AppColors.gery2.withOpacity(0.3))),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            SocialAuthButton(
              iconPath: AppIcons.googleIcon,
              onTap: () {},
            ),
            const SizedBox(width: 16),
            SocialAuthButton(
              iconPath: AppIcons.appleIcon,
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 30),
        Center(
          child: TextButton(
            onPressed: controller.loginWithPhone,
            child: const Text(
              'Login with phone (OTP)',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Don't have an account? ",
              style: TextStyle(color: AppColors.greyShade, fontSize: 16),
            ),
            GestureDetector(
              onTap: () => controller.toggleAuthView(false),
              child: const Text(
                'Register',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
