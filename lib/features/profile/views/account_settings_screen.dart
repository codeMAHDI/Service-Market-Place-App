import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_dialog/custom_dialog.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Account Settings',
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
          children: [
            _buildSettingItem(
              title: 'Change Password',
              onTap: () => Get.toNamed(AppRoutes.changePasswordScreen),
            ),
            const Divider(),
            _buildSettingItem(
              title: 'Terms of services',
              onTap: () => Get.toNamed(AppRoutes.termsConditionsScreen),
            ),
            const Divider(),
            _buildSettingItem(
              title: 'Privacy Policy',
              onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
            ),
            const Divider(),
            _buildSettingItem(
              title: 'About us',
              onTap: () => Get.toNamed(AppRoutes.aboutUsScreen),
            ),
            const Divider(),
            _buildSettingItem(
              title: 'Delete Account',
              isDestructive: true,
              onTap: () {
                CustomConfirmationDialog.show(
                  title: 'Confirm deleting your account?',
                  onYesTap: () {
                    Get.back(); // close dialog
                    Get.offAllNamed(AppRoutes.chooseRoleScreen);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDestructive ? Colors.red : AppColors.black,
              ),
            ),
            if (!isDestructive)
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.greyShade,
              ),
          ],
        ),
      ),
    );
  }
}
