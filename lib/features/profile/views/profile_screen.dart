import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import 'package:service_market_place_app/global_widgets/custom_dialog.dart';
import '../widgets/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    AppImages.premiumBarberShop, // Placeholder for profile image
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'John smith',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Dentist',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.black.withOpacity(0.5),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),
            const Text(
              'Profile information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 24),
            ProfileMenuItem(
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () => Get.toNamed(AppRoutes.editProfileScreen),
            ),
            ProfileMenuItem(
              icon: Icons.settings_outlined,
              title: 'Account Settings',
              onTap: () => Get.toNamed(AppRoutes.accountSettingsScreen),
            ),
            ProfileMenuItem(
              icon: Icons.history,
              title: 'Payment History',
              onTap: () => Get.toNamed(AppRoutes.paymentHistoryScreen),
            ),
            ProfileMenuItem(
              icon: Icons.logout,
              title: 'Logout',
              isLogout: true,
              onTap: () {
                CustomConfirmationDialog.show(
                  title: 'Do you want to Log out?',
                  onYesTap: () {
                    Get.back(); // close dialog
                    Get.offAllNamed(AppRoutes.chooseRoleScreen);
                  },
                );
              },
            ),
            const SizedBox(height: 100), // Padding for bottom nav bar
          ],
        ),
      ),
    );
  }
}
