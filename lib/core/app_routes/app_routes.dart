import 'package:get/get.dart';
import 'package:service_market_place_app/features/splash/splash_screen.dart';


class AppRoutes {
  /// ==================== COMMON ROUTES (Both Roles) ====================
  static const String splashScreen = "/splash_screen";


  /// ==================== CUSTOMER ROLE ROUTES ====================


  /// ==================== PROVIDER ROLE ROUTES ====================


  /// ==================== SHARED ROUTES (Profile - Both Roles) ====================


  static List<GetPage> routes = [
    /// ==================== COMMON PAGES ====================
    GetPage(name: splashScreen, page: () => const SplashScreen()),


    /// ==================== CUSTOMER PAGES ====================


    /// ==================== PROVIDER PAGES ====================


    /// ==================== SHARED PAGES (Profile - Both Roles) ====================

  ];
}

