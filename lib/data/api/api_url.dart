class ApiUrl {
  static String socketUrl({required String id}) => "http://3.23.1.245:5002?userId=$id";

  // static const String baseUrl = "https://receiver-hire-announcement-lodge.trycloudflare.com/api/v1";
  static const String baseUrl = "https://mystery-whale-remaining-laugh.trycloudflare.com/api/v1/";
  static const String imageUrl = "http://10.10.20.42:8001";


  ///========================= Authentication =========================
  static const String signUp = "user/create_user";
  static const String verifyOtp = "user/user_verification";
  static const String login = "auth/login_user";
  static const String forgotPassword = "user/forgot_password";
  static const String verifyForgotOtp = "user/verification_forgot_user";
  static const String resetPassword = "user/reset_password";
  ///========================= Profile Screen=========================


  ///========================= Legal Documents =========================


  ///========================= Provider Profile Setup =========================


///========================= Customer =========================


///=========================  Provider =========================





}