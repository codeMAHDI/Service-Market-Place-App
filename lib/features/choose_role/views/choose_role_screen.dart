import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_icons/app_icons.dart';
import '../view_models/choose_role_controller.dart';
import '../widgets/role_card.dart';

class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChooseRoleController(), permanent: true);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Select Your Role',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Choose how you'll use our app",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.greyShade,
              ),
            ),
            const SizedBox(height: 40),

            // Customer Card
            RoleCard(
              title: 'Customer',
              subtitle: 'Book services, manage bookings, and communicate with cleaners.',
              iconWidget: SvgPicture.asset(
                AppIcons.consumer,
                height: 48,
                width: 48,
                colorFilter: const ColorFilter.mode(
                    AppColors.primary, BlendMode.srcIn),
              ),
              onTap: () => controller.selectRole('Customer'),
              role: 'Customer',
              controller: controller,
            ),

            const SizedBox(height: 20),

            // Cleaner Card
            RoleCard(
              title: 'Cleaner',
              subtitle: 'View and complete tasks, and receive direct payments.',
              iconWidget: Image.asset(
                AppIcons.cleaner,
                height: 48,
                width: 48,
                color: AppColors.primary,
              ),
              onTap: () => controller.selectRole('Cleaner'),
              role: 'Cleaner',
              controller: controller,
            ),
          ],
        ),
      ),
    );
  }
}

