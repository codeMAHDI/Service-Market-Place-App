import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/auth_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          text: 'Full Name',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.registerNameController,
          hintText: 'Enter your full name',
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.person_outline, color: AppColors.gery2,size: 20,),
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 20),
        const CustomText(
          text: 'Email Address',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.registerEmailController,
          hintText: 'Enter your email or phone',
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gery2,size: 20,),
          keyboardType: TextInputType.emailAddress,
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 20),
        const CustomText(
          text: 'Location',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.registerLocationController,
          hintText: 'Location',
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.gery2,size: 20,),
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
          textEditingController: controller.registerPasswordController,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          hintText: 'Enter your password',
          isPassword: true,
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2,size: 20,),
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 20),
        const CustomText(
          text: 'Confirm Password',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller.registerConfirmPasswordController,
          hintText: 'Enter your password',
          isPassword: true,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gery2,size: 20,),
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
        const SizedBox(height: 30),
        Obx(() => controller.isRegistering.value
            ? const Center(child: CustomLoader())
            : SizedBox(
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
              )),
        const SizedBox(height: 40),
      ],
    );
  }
}
