import 'package:get/get.dart';
import 'package:service_market_place_app/features/splash/views/splash_screen.dart';
import 'package:service_market_place_app/features/onboarding/views/onboarding_screen.dart';
import 'package:service_market_place_app/features/choose_role/views/choose_role_screen.dart';
import 'package:service_market_place_app/features/auth/views/auth_screen.dart';
import 'package:service_market_place_app/features/auth/views/forgot_password_screen.dart';
import 'package:service_market_place_app/features/auth/views/verify_otp_screen.dart';
import 'package:service_market_place_app/features/auth/views/set_new_password_screen.dart';


class AppRoutes {
  /// ==================== COMMON ROUTES (Both Roles) ====================
  static const String splashScreen = "/splash_screen";
  static const String onboardingScreen = "/onboarding_screen";
  static const String chooseRoleScreen = "/choose_role_screen";

  /// ==================== AUTH ROUTES ====================
  static const String authScreen = "/auth_screen";
  static const String forgotPasswordScreen = "/forgot_password_screen";
  static const String verifyOtpScreen = "/verify_otp_screen";
  static const String setNewPasswordScreen = "/set_new_password_screen";

  /// ==================== CUSTOMER ROLE ROUTES ====================


  /// ==================== PROVIDER ROLE ROUTES ====================


  /// ==================== SHARED ROUTES (Profile - Both Roles) ====================


  static List<GetPage> routes = [
    /// ==================== COMMON PAGES ====================
    GetPage(name: splashScreen, page: () => const SplashScreen()),
    GetPage(name: onboardingScreen, page: () => const OnboardingScreen()),
    GetPage(name: chooseRoleScreen, page: () => const ChooseRoleScreen()),
    
    GetPage(name: authScreen, page: () => const AuthScreen()),
    GetPage(name: forgotPasswordScreen, page: () => const ForgotPasswordScreen()),
    GetPage(name: verifyOtpScreen, page: () => const VerifyOtpScreen()),
    GetPage(name: setNewPasswordScreen, page: () => const SetNewPasswordScreen()),

    /// ==================== CUSTOMER PAGES ====================


    /// ==================== PROVIDER PAGES ====================


    /// ==================== SHARED PAGES (Profile - Both Roles) ====================

  ];
}

