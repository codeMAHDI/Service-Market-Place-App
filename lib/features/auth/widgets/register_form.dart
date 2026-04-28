import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/auth_controller.dart';
import 'labeled_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledTextField(
          label: 'Full Name',
          hintText: 'Enter your full name',
          controller: controller.registerNameController,
        ),
        const SizedBox(height: 20),
        LabeledTextField(
          label: 'Email Address',
          hintText: 'Enter your email or phone',
          controller: controller.registerEmailController,
          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gery2),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        LabeledTextField(
          label: 'Location',
          hintText: 'Location',
          controller: controller.registerLocationController,
          prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.gery2),
        ),
        const SizedBox(height: 20),
        LabeledTextField(
          label: 'Password',
          hintText: 'Enter your password',
          controller: controller.registerPasswordController,
          isPassword: true,
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2),
        ),
        const SizedBox(height: 20),
        LabeledTextField(
          label: 'Confirm Password',
          hintText: 'Enter your password',
          controller: controller.registerConfirmPasswordController,
          isPassword: true,
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: controller.register,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: const CustomText(
              text: 'Sign Up',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.gery2.withOpacity(0.3))),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: CustomText(
                text: 'Sing up with',
                color: AppColors.greyShade,
              ),
            ),
            Expanded(child: Divider(color: AppColors.gery2.withOpacity(0.3))),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
