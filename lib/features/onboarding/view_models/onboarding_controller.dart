import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class OnboardingModel {
  final String image;
  final String titlePart1;
  final String titleHighlight;
  final String titlePart2;
  final String subtitle;

  OnboardingModel({
    required this.image,
    required this.titlePart1,
    required this.titleHighlight,
    required this.titlePart2,
    required this.subtitle,
  });
}

class OnboardingController extends GetxController {
  var currentIndex = 0.obs;
  late PageController pageController;

  final List<OnboardingModel> onboardingPages = [
    OnboardingModel(
      image: AppImages.onboarding1,
      titlePart1: 'Trusted ',
      titleHighlight: '',
      titlePart2: 'Professionals',
      subtitle: 'Background-checked and highly-rated\nexperts you can rely on.',
    ),
    OnboardingModel(
      image: AppImages.onboarding2,
      titlePart1: 'Book Cleaning\n',
      titleHighlight: 'in Seconds',
      titlePart2: '',
      subtitle: 'Background-checked and highly-rated\nexperts you can rely on.',
    ),
    OnboardingModel(
      image: AppImages.onboarding3,
      titlePart1: 'Relax While We\n',
      titleHighlight: 'Clean',
      titlePart2: '',
      subtitle: 'Spend your time on what matters\nwhile we handle the rest.',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void nextPage() {
    if (currentIndex.value < onboardingPages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      getStarted();
    }
  }

  void skip() {
    getStarted();
  }

  void getStarted() {
    Get.offAllNamed(AppRoutes.chooseRoleScreen);
  }
}
