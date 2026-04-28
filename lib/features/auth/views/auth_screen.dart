import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../view_models/auth_controller.dart';
import '../view_models/auth_controller.dart';
import '../../../global_widgets/custom_text/custom_text.dart';
import '../widgets/auth_toggle_bar.dart';
import '../widgets/login_form.dart';
import '../widgets/register_form.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // App Logo
              Image.asset(
                AppImages.appLogo,
                height: 70,
                width: 70,
              ),
              const SizedBox(height: 16),
              
              // Only show this text on login view based on the screenshot, 
              // or maybe it's always there. Let's make it conditional or static.
              Obx(() => controller.isLogin.value 
                ? const CustomText(
                    text: 'Get started with easy cleaning services',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyShade,
                  )
                : const SizedBox.shrink()),
                
              const SizedBox(height: 30),

              // Toggle Bar
              Obx(() => AuthToggleBar(
                    isLogin: controller.isLogin.value,
                    onToggle: controller.toggleAuthView,
                  )),
                  
              const SizedBox(height: 30),

              // Form
              Obx(() => controller.isLogin.value
                  ? const LoginForm()
                  : const RegisterForm()),
            ],
          ),
        ),
      ),
    );
  }
}
