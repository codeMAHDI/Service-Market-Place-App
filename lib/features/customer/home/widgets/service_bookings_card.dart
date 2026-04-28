import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/features/customer/dashboard/view_models/customer_dashboard_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_image/custom_image.dart';
import 'package:service_market_place_app/utils/app_icons/app_icons.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';

class ServiceBookingsCard extends StatelessWidget {
  const ServiceBookingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (Get.isRegistered<CustomerDashboardController>()) {
          Get.find<CustomerDashboardController>().changePage(1);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomImage(imageSrc: AppIcons.bookings,imageColor: AppColors.primary,height: 20,width: 20),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const CustomText(
                  bottom: 1,
                  text: '2',
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const CustomText(
            text: 'Service Bookings',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
          const SizedBox(height: 4),
          CustomText(
            text: 'Ongoing',
            fontSize: 14,
            color: AppColors.gery2,
          ),
        ],
      ),
    ));
  }
}
