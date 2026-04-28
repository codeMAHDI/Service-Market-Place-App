import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import '../widgets/trusted_service_card.dart';

class FindTrustedServicesScreen extends StatelessWidget {
  const FindTrustedServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Array of placeholder images to simulate different services
    final List<String> images = [
      AppImages.premiumBarberShop,
      AppImages.elegantHairSalon,
      AppImages.luxuryNailSalon,
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: const CustomText(
          text: 'Find Trusted Services',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: CustomTextField(
              hintText: 'Search service',
              prefixIcon: const Icon(
                Icons.search,
                color: AppColors.gery2,
              ),
              fillColor: AppColors.white,
              fieldBorderColor: AppColors.gery2.withOpacity(0.3),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              itemCount: images.length,
              separatorBuilder: (context, index) => const SizedBox(height: 24),
              itemBuilder: (context, index) {
                return TrustedServiceCard(
                  imagePath: images[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
