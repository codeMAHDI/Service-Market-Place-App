import 'package:get/get.dart';
import 'package:service_market_place_app/features/splash/views/splash_screen.dart';
import 'package:service_market_place_app/features/onboarding/views/onboarding_screen.dart';
import 'package:service_market_place_app/features/choose_role/views/choose_role_screen.dart';
import 'package:service_market_place_app/features/auth/views/auth_screen.dart';
import 'package:service_market_place_app/features/auth/views/forgot_password_screen.dart';
import 'package:service_market_place_app/features/auth/views/verify_otp_screen.dart';
import 'package:service_market_place_app/features/auth/views/set_new_password_screen.dart';
import 'package:service_market_place_app/features/customer/dashboard/views/customer_dashboard_screen.dart';
import 'package:service_market_place_app/features/customer/home/views/find_trusted_services_screen.dart';
import 'package:service_market_place_app/global_widgets/custom_nav_bar/provider_nav_bar.dart';
import 'package:service_market_place_app/features/provider/profile_setup/views/cleaner_profile_setup_screen.dart';
import 'package:service_market_place_app/features/provider/jobs/views/open_jobs_screen.dart';
import 'package:service_market_place_app/features/provider/jobs/views/job_details_screen.dart';
import 'package:service_market_place_app/features/provider/jobs/views/work_progress_screen.dart';
import 'package:service_market_place_app/features/provider/jobs/views/job_completed_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/book_service_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/customize_service_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/schedule_service_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/review_service_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/payment_screen.dart';
import 'package:service_market_place_app/features/customer/booking/views/booking_confirmed_screen.dart';
import 'package:service_market_place_app/features/customer/bookings/views/booking_details_screen.dart';
import 'package:service_market_place_app/features/customer/bookings/views/service_rating_screen.dart';
import 'package:service_market_place_app/features/profile/views/edit_profile_screen.dart';
import 'package:service_market_place_app/features/profile/views/account_settings_screen.dart';
import 'package:service_market_place_app/features/profile/views/change_password_screen.dart';
import 'package:service_market_place_app/features/profile/views/legal_policy_screen.dart';
import 'package:service_market_place_app/features/profile/views/payment_history_screen.dart';
import 'package:service_market_place_app/features/chat/views/chat_list_screen.dart';
import 'package:service_market_place_app/features/chat/views/chat_details_screen.dart';
import 'package:service_market_place_app/features/chat/bindings/chat_binding.dart';
import 'package:service_market_place_app/features/customer/booking/bindings/booking_binding.dart';
import 'package:service_market_place_app/features/customer/dashboard/bindings/customer_dashboard_binding.dart';
import 'package:service_market_place_app/features/customer/home/bindings/customer_home_binding.dart';
import 'package:service_market_place_app/features/splash/bindings/splash_binding.dart';
import 'package:service_market_place_app/features/onboarding/bindings/onboarding_binding.dart';
import 'package:service_market_place_app/features/choose_role/bindings/choose_role_binding.dart';
import 'package:service_market_place_app/features/auth/bindings/auth_binding.dart';
import 'package:service_market_place_app/features/provider/earnings/bindings/provider_earnings_binding.dart';
import 'package:service_market_place_app/features/provider/home/bindings/provider_home_binding.dart';
import 'package:service_market_place_app/features/provider/jobs/bindings/open_jobs_binding.dart';
import 'package:service_market_place_app/features/provider/jobs/bindings/job_details_binding.dart';
import 'package:service_market_place_app/features/provider/jobs/bindings/work_progress_binding.dart';
import 'package:service_market_place_app/features/provider/profile_setup/bindings/cleaner_profile_setup_binding.dart';
<<<<<<< HEAD
import 'package:service_market_place_app/features/customer/bookings/bindings/service_rating_binding.dart';
=======
import 'package:service_market_place_app/features/notification/views/notification_screen.dart';
import 'package:service_market_place_app/features/notification/bindings/notification_binding.dart';
>>>>>>> 70f1b83 (Added notification screen)

class AppRoutes {
  /// ==================== INITIAL & AUTH ROUTES ====================
  static const String splashScreen = "/splash_screen";
  static const String onboardingScreen = "/onboarding_screen";
  static const String chooseRoleScreen = "/choose_role_screen";
  static const String authScreen = "/auth_screen";
  static const String forgotPasswordScreen = "/forgot_password_screen";
  static const String verifyOtpScreen = "/verify_otp_screen";
  static const String setNewPasswordScreen = "/set_new_password_screen";

  /// ==================== SHARED ROUTES (Profile & Chat) ====================
  static const String editProfileScreen = "/edit_profile_screen";
  static const String accountSettingsScreen = "/account_settings_screen";
  static const String changePasswordScreen = "/change_password_screen";
  static const String termsConditionsScreen = "/terms_conditions_screen";
  static const String privacyPolicyScreen = "/privacy_policy_screen";
  static const String aboutUsScreen = "/about_us_screen";
  static const String paymentHistoryScreen = "/payment_history_screen";
  static const String chatListScreen = "/chat_list_screen";
  static const String chatDetailsScreen = "/chat_details_screen";
  static const String notificationScreen = "/notification_screen";

  /// ==================== CUSTOMER ROLE ROUTES ====================
  static const String customerDashboardScreen = "/customer_dashboard_screen";
  static const String findTrustedServicesScreen = "/find_trusted_services_screen";
  static const String bookServiceScreen = "/book_service_screen";
  static const String customizeServiceScreen = "/customize_service_screen";
  static const String scheduleServiceScreen = "/schedule_service_screen";
  static const String reviewServiceScreen = "/review_service_screen";
  static const String paymentScreen = "/payment_screen";
  static const String bookingConfirmedScreen = "/booking_confirmed_screen";
  static const String bookingDetailsScreen = "/booking_details_screen";
  static const String serviceRatingScreen = "/service_rating_screen";

  /// ==================== CLEANER ROLE ROUTES ====================
  static const String cleanerDashboardScreen = "/cleaner_dashboard_screen";
  static const String cleanerProfileSetupScreen = "/cleaner_profile_setup_screen";
  static const String openJobsScreen = "/open_jobs_screen";
  static const String jobDetailsScreen = "/job_details_screen";
  static const String workProgressScreen = "/work_progress_screen";
  static const String jobCompletedScreen = "/job_completed_screen";

  static List<GetPage> routes = [
    /// ==================== INITIAL & AUTH PAGES ====================
    GetPage(name: splashScreen, page: () => const SplashScreen(), binding: SplashBinding()),
    GetPage(name: onboardingScreen, page: () => const OnboardingScreen(), binding: OnboardingBinding()),
    GetPage(name: chooseRoleScreen, page: () => const ChooseRoleScreen(), binding: ChooseRoleBinding()),
    GetPage(name: authScreen, page: () => const AuthScreen(), binding: AuthBinding()),
    GetPage(name: forgotPasswordScreen, page: () => const ForgotPasswordScreen(), binding: AuthBinding()),
    GetPage(name: verifyOtpScreen, page: () => const VerifyOtpScreen(), binding: AuthBinding()),
    GetPage(name: setNewPasswordScreen, page: () => const SetNewPasswordScreen(), binding: AuthBinding()),

    /// ==================== SHARED PAGES (Profile & Chat) ====================
    GetPage(name: editProfileScreen, page: () => const EditProfileScreen()),
    GetPage(name: accountSettingsScreen, page: () => const AccountSettingsScreen()),
    GetPage(name: changePasswordScreen, page: () => const ChangePasswordScreen()),
    GetPage(name: termsConditionsScreen, page: () => const LegalPolicyScreen(title: 'Terms of Conditions')),
    GetPage(name: privacyPolicyScreen, page: () => const LegalPolicyScreen(title: 'Privacy Policy')),
    GetPage(name: aboutUsScreen, page: () => const LegalPolicyScreen(title: 'About us')),
    GetPage(name: paymentHistoryScreen, page: () => const PaymentHistoryScreen()),
    GetPage(name: chatListScreen, page: () => const ChatListScreen(), binding: ChatBinding()),
    GetPage(name: chatDetailsScreen, page: () => const ChatDetailsScreen(), binding: ChatBinding()),
    GetPage(name: notificationScreen, page: () => const NotificationScreen(), binding: NotificationBinding()),

    /// ==================== CUSTOMER PAGES ====================
    GetPage(name: customerDashboardScreen, page: () => const CustomerDashboardScreen(), binding: CustomerDashboardBinding()),
    GetPage(name: findTrustedServicesScreen, page: () => const FindTrustedServicesScreen(), binding: CustomerHomeBinding()),
    GetPage(name: bookServiceScreen, page: () => const BookServiceScreen(), binding: BookingBinding()),
    GetPage(name: customizeServiceScreen, page: () => const CustomizeServiceScreen(), binding: BookingBinding()),
    GetPage(name: scheduleServiceScreen, page: () => const ScheduleServiceScreen(), binding: BookingBinding()),
    GetPage(name: reviewServiceScreen, page: () => const ReviewServiceScreen(), binding: BookingBinding()),
    GetPage(name: paymentScreen, page: () => const PaymentScreen(), binding: BookingBinding()),
    GetPage(name: bookingConfirmedScreen, page: () => const BookingConfirmedScreen(), binding: BookingBinding()),
    GetPage(name: bookingDetailsScreen, page: () => const BookingDetailsScreen()),
    GetPage(name: serviceRatingScreen, page: () => const ServiceRatingScreen(), binding: ServiceRatingBinding()),

    /// ==================== CLEANER PAGES ====================
    GetPage(name: cleanerDashboardScreen, page: () => const ProviderNavBar(), binding: ProviderHomeBinding()),
    GetPage(name: cleanerProfileSetupScreen, page: () => const CleanerProfileSetupScreen(), binding: CleanerProfileSetupBinding()),
    GetPage(name: openJobsScreen, page: () => const OpenJobsScreen(), binding: OpenJobsBinding()),
    GetPage(name: jobDetailsScreen, page: () => const JobDetailsScreen(), binding: JobDetailsBinding()),
    GetPage(name: workProgressScreen, page: () => const WorkProgressScreen(), binding: WorkProgressBinding()),
    GetPage(name: jobCompletedScreen, page: () => const JobCompletedScreen(), binding: WorkProgressBinding()),
  ];
}
