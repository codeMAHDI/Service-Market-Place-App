import 'package:get/get.dart';
import 'package:service_market_place_app/features/splash/splash_screen.dart';

class AppRoutes {
  static const String splashScreen = "/splash_screen";

  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => const SplashScreen()),
  ];
}
