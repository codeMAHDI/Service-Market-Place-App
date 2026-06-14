import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_icons/app_icons.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomText(
              text: 'Good Evening, Mr.\nRahman 👋',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primary,
                  size: 16,
                ),
                const SizedBox(width: 4),
                CustomText(
                  text: 'New York, NY',
                  fontSize: 14,
                  color: AppColors.black.withOpacity(0.6),
                ),
              ],
            ),
          ],
        ),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.notificationScreen),
          child: Stack(
            children: [
              SvgPicture.asset(
                AppIcons.notification,
                height: 24,
                width: 24,
                colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
