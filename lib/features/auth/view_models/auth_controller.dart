import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'dart:convert';
import 'package:service_market_place_app/data/api/api_client.dart';
import 'package:service_market_place_app/data/api/api_url.dart';
import 'package:service_market_place_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:service_market_place_app/features/choose_role/view_models/choose_role_controller.dart';
import 'package:service_market_place_app/utils/app_const/app_const.dart';
import 'package:service_market_place_app/data/local/shared_prefe.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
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

  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();

  // OTP & Reset Password
  var currentOtp = ''.obs;
  String resetPasswordToken = '';

  void toggleAuthView(bool loginView) {
    isLogin.value = loginView;
  }

  var isLoggingIn = false.obs;

  Future<void> login() async {
    // Input Validation
    if (loginEmailController.text.trim().isEmpty) {
      showCustomSnackBar("Email cannot be empty", isError: true);
      return;
    }

    if (!GetUtils.isEmail(loginEmailController.text.trim())) {
      showCustomSnackBar("Please enter a valid email address", isError: true);
      return;
    }

    if (loginPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Password cannot be empty", isError: true);
      return;
    }

    isLoggingIn.value = true;

    try {
      String selectedRole = 'customer';
      if (Get.isRegistered<ChooseRoleController>()) {
        selectedRole = Get.find<ChooseRoleController>().selectedRole.value.toLowerCase();
      }

      Map<String, String> body = {
        "email": loginEmailController.text.trim(),
        "password": loginPasswordController.text.trim(),
      };

      var response = await ApiClient.postData(
        ApiUrl.login,
        jsonEncode(body),
        headers: {'Content-Type': 'application/json'}
      );

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Decode Role and Validate
        String? accessToken = jsonResponse['data']?['accessToken'];
        String role = 'customer'; // Default role

        if (accessToken != null && accessToken.isNotEmpty) {
          try {
            // Decode the token to get actual role
            Map<String, dynamic> decodedToken = JwtDecoder.decode(accessToken);
            role = decodedToken['role']?.toString().toLowerCase() ?? 'customer';
            debugPrint("Decoded Role: $role | Selected Role: $selectedRole");

            // Validate if the backend role matches the selected role
            if (role != selectedRole) {
              showCustomSnackBar("You are not allowed to login as a ${selectedRole.capitalizeFirst}.", isError: true);
              isLoggingIn.value = false;
              return; // Stop login process
            }

            // Save token only if validation passes
            await SharePrefsHelper.setString(AppConstants.bearerToken, accessToken);
          } catch (e) {
            debugPrint("Error decoding token: $e");
          }
        }

        // If validation passed, show success message
        String successMsg = jsonResponse['message'] ?? "Successfully Login";
        showCustomSnackBar(successMsg, isError: false);

        loginEmailController.clear();
        loginPasswordController.clear();
        currentOtp.value = '';

        // Navigate based on decoded role
        if (role.toLowerCase() == 'cleaner') {
          Get.offAllNamed(AppRoutes.cleanerProfileSetupScreen);
        } else {
          Get.offAllNamed(AppRoutes.customerDashboardScreen);
        }
      } else {
        String errorMsg = jsonResponse['message'] ?? "Login failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in login: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isLoggingIn.value = false;
    }
  }

  // Status
  var isRegistering = false.obs;

  Future<void> register() async {
    // [Step 1] Input Validation
    if (registerNameController.text.trim().isEmpty ||
        registerEmailController.text.trim().isEmpty ||
        registerLocationController.text.trim().isEmpty) {
      showCustomSnackBar("All fields are required", isError: true);
      return;
    }

    if (!GetUtils.isEmail(registerEmailController.text.trim())) {
      showCustomSnackBar("Please enter a valid email address", isError: true);
      return;
    }

    if (registerPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Password cannot be empty", isError: true);
      return;
    }

    if (registerPasswordController.text.length < 6) {
      showCustomSnackBar("Password must be at least 6 characters long", isError: true);
      return;
    }

    if (registerConfirmPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Confirm Password cannot be empty", isError: true);
      return;
    }

    if (registerPasswordController.text != registerConfirmPasswordController.text) {
      showCustomSnackBar("Passwords do not match", isError: true);
      return;
    }

    // [Step 2] Loading Start
    isRegistering.value = true;

    try {
      // Get selected role from ChooseRoleController
      String role = 'customer'; // Default role
      if (Get.isRegistered<ChooseRoleController>()) {
        role = Get.find<ChooseRoleController>().selectedRole.value.toLowerCase();
      }

      // [Step 3] Prepare Request Body
      Map<String, String> body = {
        "name": registerNameController.text.trim(),
        "email": registerEmailController.text.trim(),
        "role": role,
        "password": registerPasswordController.text.trim(),
        "location": registerLocationController.text.trim(),
      };

      // [Step 4] Without File (Raw JSON Request)
      var response = await ApiClient.postData(
        ApiUrl.signUp, 
        jsonEncode(body), 
        headers: {'Content-Type': 'application/json'} 
      );

      // [Step 5] Universal Decoding
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      // [Step 6] Status Check (200 OK or 201 Created)
      if (response.statusCode == 200 || response.statusCode == 201) {
        
        // [Step 7] Success Logic
        String successMsg = jsonResponse['data']?['message'] ?? "Account created successfully. OTP sent to email.";
        showCustomSnackBar(successMsg, isError: false);
        
        // Navigate to OTP Screen
        Get.toNamed(
          AppRoutes.verifyOtpScreen, 
          arguments: {
            'isFromSignUp': true,
            'email': registerEmailController.text.trim(),
          }
        );

      } else {
        // [Step 8] API Error Handling
        String errorMsg = jsonResponse['message'] ?? "Registration failed";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      // [Step 9] Exception Handling
      debugPrint("Error in register: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      // [Step 10] Stop Loading
      isRegistering.value = false;
    }
  }

  void loginWithPhone() {
    print("Login with Phone OTP");
  }

  void forgotPassword() {
    Get.toNamed(AppRoutes.forgotPasswordScreen);
  }

  var isSendingForgotLink = false.obs;

  Future<void> sendForgotPasswordLink() async {
    String email = forgotPasswordEmailController.text.trim();
    
    if (email.isEmpty) {
      showCustomSnackBar("Email cannot be empty", isError: true);
      return;
    }
    
    if (!GetUtils.isEmail(email)) {
      showCustomSnackBar("Please enter a valid email address", isError: true);
      return;
    }

    isSendingForgotLink.value = true;
    
    try {
      Map<String, String> body = {
        "email": email
      };

      var response = await ApiClient.postData(
        ApiUrl.forgotPassword,
        jsonEncode(body),
        headers: {'Content-Type': 'application/json'}
      );

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['data']?['message'] ?? jsonResponse['message'] ?? "Successfully Send Email";
        showCustomSnackBar(successMsg, isError: false);

        Get.toNamed(
          AppRoutes.verifyOtpScreen,
          arguments: {
            'isFromSignUp': false,
            'email': email,
          }
        );
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to send email";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in sendForgotPasswordLink: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isSendingForgotLink.value = false;
    }
  }

  var isVerifyingOtp = false.obs;

  Future<void> verifyOtp() async {
    String otp = currentOtp.value;
    
    if (otp.isEmpty || otp.length < 4) {
      showCustomSnackBar("Please enter a valid OTP", isError: true);
      return;
    }

    bool isFromSignUp = Get.arguments?['isFromSignUp'] ?? false;

    if (isFromSignUp) {
      // -------------------- SIGN UP OTP VERIFICATION --------------------
      isVerifyingOtp.value = true;
      try {
        Map<String, String> body = {
          "verificationCode": otp
        };

        var response = await ApiClient.patchData(
          ApiUrl.verifyOtp,
          jsonEncode(body),
          headers: {'Content-Type': 'application/json'}
        );

        var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

        if (response.statusCode == 200 || response.statusCode == 201) {
          String successMsg = jsonResponse['message'] ?? "OTP Verified Successfully";
          showCustomSnackBar(successMsg, isError: false);

          // Save Token to Local Storage
          String? accessToken = jsonResponse['data']?['accessToken'];
          if (accessToken != null && accessToken.isNotEmpty) {
            await SharePrefsHelper.setString(AppConstants.bearerToken, accessToken);
          }

          // Go back to login screen
          // We use Get.until to avoid destroying the AuthController while the screen is still in stack
          Get.until((route) => route.settings.name == AppRoutes.authScreen);
          // Optional: switch to login tab and clear fields
          isLogin.value = true;
          registerNameController.clear();
          registerEmailController.clear();
          registerPasswordController.clear();
          registerConfirmPasswordController.clear();
          registerLocationController.clear();
          currentOtp.value = '';
        } else {
          String errorMsg = jsonResponse['message'] ?? "Verification failed";
          showCustomSnackBar(errorMsg, isError: true);
        }
      } catch (e) {
        debugPrint("Error in verifyOtp: $e");
        showCustomSnackBar("Something went wrong", isError: true);
      } finally {
        isVerifyingOtp.value = false;
      }
    } else {
      // -------------------- FORGOT PASSWORD OTP VERIFICATION --------------------
      isVerifyingOtp.value = true;
      try {
        Map<String, String> body = {
          "verificationCode": otp,
        };

        var response = await ApiClient.postData(
          ApiUrl.verifyForgotOtp,
          jsonEncode(body),
          headers: {'Content-Type': 'application/json'}
        );

        var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

        if (response.statusCode == 200 || response.statusCode == 201) {
          String successMsg = jsonResponse['message'] ?? "Successfully Verify User";
          showCustomSnackBar(successMsg, isError: false);

          // Save Token to local storage and variable
          String? accessToken = jsonResponse['data']?['accessToken'];
          if (accessToken != null && accessToken.isNotEmpty) {
            await SharePrefsHelper.setString(AppConstants.bearerToken, accessToken);
            resetPasswordToken = accessToken;
          }

          currentOtp.value = '';
          Get.toNamed(AppRoutes.setNewPasswordScreen);
        } else {
          String errorMsg = jsonResponse['message'] ?? "Verification failed";
          showCustomSnackBar(errorMsg, isError: true);
        }
      } catch (e) {
        debugPrint("Error in verifyForgotOtp: $e");
        showCustomSnackBar("Something went wrong", isError: true);
      } finally {
        isVerifyingOtp.value = false;
      }
    }
  }

  var isResettingPassword = false.obs;

  Future<void> setNewPassword() async {
    if (newPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Password cannot be empty", isError: true);
      return;
    }

    if (newPasswordController.text.length < 6) {
      showCustomSnackBar("Password must be at least 6 characters long", isError: true);
      return;
    }

    if (newPasswordController.text != confirmNewPasswordController.text) {
      showCustomSnackBar("Passwords do not match", isError: true);
      return;
    }

    isResettingPassword.value = true;

    try {
      // If resetPasswordToken is empty, try to get from local storage just in case
      if (resetPasswordToken.isEmpty) {
        resetPasswordToken = await SharePrefsHelper.getString(AppConstants.bearerToken);
      }

      Map<String, String> body = {
        "token": resetPasswordToken,
        "password": newPasswordController.text.trim(),
      };

      var response = await ApiClient.postData(
        ApiUrl.resetPassword,
        jsonEncode(body),
        headers: {'Content-Type': 'application/json'}
      );

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['data']?['message'] ?? jsonResponse['message'] ?? "Successfully Reset Password";
        showCustomSnackBar(successMsg, isError: false);

        newPasswordController.clear();
        confirmNewPasswordController.clear();
        forgotPasswordEmailController.clear();
        resetPasswordToken = '';

        // Navigate back to login
        Get.offAllNamed(AppRoutes.authScreen);
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to reset password";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in resetPassword: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isResettingPassword.value = false;
    }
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
    super.onClose();
  }
}
