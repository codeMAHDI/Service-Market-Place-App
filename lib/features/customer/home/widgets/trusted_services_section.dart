import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import 'trusted_service_card.dart';

class TrustedServicesSection extends StatelessWidget {
  const TrustedServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const CustomText(
              text: 'Find Trusted Services',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            TextButton(
              onPressed: () => Get.toNamed(AppRoutes.findTrustedServicesScreen),
              child: const CustomText(
                text: 'VIEW ALL',
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const TrustedServiceCard(
          imagePath: AppImages.premiumBarberShop, // Placeholder image
        ),
      ],
    );
  }
}
