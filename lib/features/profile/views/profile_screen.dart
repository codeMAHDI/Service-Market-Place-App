import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_dialog/custom_dialog.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:service_market_place_app/features/profile/view_models/profile_controller.dart';
import 'package:service_market_place_app/data/api/api_url.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomRoyelAppbar(
        titleName: 'Profile',
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CustomLoader());
        }

        var profile = controller.profileModel.value;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Profile Header
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 2),
                      image: DecorationImage(
                        image: profile?.photo != null && profile!.photo!.isNotEmpty
                            ? NetworkImage('${ApiUrl.imageUrl}${profile.photo}')
                            : const NetworkImage('https://i.pravatar.cc/150?img=12'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: profile?.name ?? 'Unknown',
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                        if (controller.userRole.value.toLowerCase() == 'cleaner')
                          Padding(
                            padding: EdgeInsets.only(top: 4.h),
                            child: CustomText(
                              text: 'Professional ${controller.userRole.value.capitalizeFirst}',
                              fontSize: 14.sp,
                              color: AppColors.greyShade,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        else
                          SizedBox(height: 12.h), // Pushes the name slightly up when role text is absent
                      ],
                    ),
                  ),
                  if (controller.userRole.value.toLowerCase() == 'cleaner')
                    const Icon(Icons.verified, color: Colors.blue, size: 24),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            CustomText(
              text: 'Profile information',
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            SizedBox(height: 20.h),

            // Menu Items Container
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileTile(
                    icon: Icons.person_outline,
                    title: 'Edit Profile',
                    onTap: () => Get.toNamed(AppRoutes.editProfileScreen),
                  ),
                  const Divider(height: 1),
                  _buildProfileTile(
                    icon: Icons.settings_outlined,
                    title: 'Account Settings',
                    onTap: () => Get.toNamed(AppRoutes.accountSettingsScreen),
                  ),
                  const Divider(height: 1),
                  _buildProfileTile(
                    icon: Icons.history,
                    title: 'Payment History',
                    onTap: () => Get.toNamed(AppRoutes.paymentHistoryScreen),
                  ),
                  const Divider(height: 1),
                  _buildProfileTile(
                    icon: Icons.security_outlined,
                    title: 'Change Password',
                    onTap: () => Get.toNamed(AppRoutes.changePasswordScreen),
                  ),
                  const Divider(height: 1),
                  _buildProfileTile(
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
                ],
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      );
      }),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isLogout ? Colors.red.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: isLogout ? Colors.red : AppColors.primary,
          size: 20.sp,
        ),
      ),
      title: CustomText(
        text: title,
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        color: isLogout ? Colors.red : AppColors.black,
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.greyShade),
      onTap: onTap,
    );
  }
}
