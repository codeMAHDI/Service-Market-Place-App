import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

import 'package:service_market_place_app/features/choose_role/view_models/choose_role_controller.dart';

class AuthController extends GetxController {
  // Toggle State
  var isLogin = true.obs;

  // Controllers for Login
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // Controllers for Register
  final registerNameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerLocationController = TextEditingController();
  final registerPasswordController = TextEditingController();
  final registerConfirmPasswordController = TextEditingController();

  // Controllers for Forgot Password
  final forgotPasswordEmailController = TextEditingController();

  // Controllers for Set New Password
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();
  final otpController = TextEditingController();

  // OTP
  var currentOtp = ''.obs;

  void toggleAuthView(bool loginView) {
    isLogin.value = loginView;
  }

  void login() {
    // Implement Login logic here
    print("Login with: ${loginEmailController.text}");
    String role = 'Customer';
    if (Get.isRegistered<ChooseRoleController>()) {
      role = Get.find<ChooseRoleController>().selectedRole.value;
    }
    
    if (role == 'Cleaner') {
      Get.offAllNamed(AppRoutes.cleanerProfileSetupScreen);
    } else {
      Get.offAllNamed(AppRoutes.customerDashboardScreen);
    }
  }

  void register() {
    // Implement Register logic here
    print("Register with: ${registerEmailController.text}");
    String role = 'Customer';
    if (Get.isRegistered<ChooseRoleController>()) {
      role = Get.find<ChooseRoleController>().selectedRole.value;
    }
    
    if (role == 'Cleaner') {
      Get.offAllNamed(AppRoutes.cleanerProfileSetupScreen);
    } else {
      Get.offAllNamed(AppRoutes.customerDashboardScreen);
    }
  }

  void loginWithPhone() {
    print("Login with Phone OTP");
  }

  void forgotPassword() {
    Get.toNamed(AppRoutes.forgotPasswordScreen);
  }

  void sendForgotPasswordLink() {
    // Implement send link logic
    print("Sending link to ${forgotPasswordEmailController.text}");
    Get.toNamed(AppRoutes.verifyOtpScreen);
  }

  void verifyOtp() {
    // Implement OTP verification logic
    String otp = otpController.text.isNotEmpty ? otpController.text : currentOtp.value;
    print("Verifying OTP: $otp");
    Get.toNamed(AppRoutes.setNewPasswordScreen);
  }

  void setNewPassword() {
    // Implement set new password logic
    print("Setting new password");
    Get.offAllNamed(AppRoutes.authScreen); // Back to login
  }

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    registerNameController.dispose();
    registerEmailController.dispose();
    registerLocationController.dispose();
    registerPasswordController.dispose();
    registerConfirmPasswordController.dispose();
    forgotPasswordEmailController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    otpController.dispose();
    super.onClose();
  }
}
