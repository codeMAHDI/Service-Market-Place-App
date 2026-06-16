import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';

import 'package:service_market_place_app/features/provider/home/views/provider_home_screen.dart';
import 'package:service_market_place_app/features/provider/earnings/views/provider_earnings_screen.dart';

import 'provider_nav_controller.dart';
import 'custom_nav_bar.dart';
import 'package:service_market_place_app/features/chat/views/chat_list_screen.dart';
import 'package:service_market_place_app/features/profile/views/profile_screen.dart';

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:service_market_place_app/global_widgets/custom_dialog/custom_dialog.dart';

class ProviderNavBar extends StatelessWidget {
  const ProviderNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProviderNavController());

    final List<Widget> screens = [
      const ProviderHomeScreen(),
      const ProviderEarningsScreen(),
      const ChatListScreen(),
      const ProfileScreen(),
    ];

    return WillPopScope(
      onWillPop: () async {
        if (controller.selectedIndex.value > 0) {
          controller.changeIndex(controller.selectedIndex.value - 1);
          return false;
        } else {
          CustomConfirmationDialog.show(
            title: 'Do you want to close the App?',
            onYesTap: () {
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else {
                exit(0);
              }
            },
          );
          return false;
        }
      },
      child: Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: Obx(() => screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => CustomNavBar(
          role: 'CLEANER',
          selectedIndex: controller.selectedIndex.value,
          onItemSelected: controller.changeIndex,
        ),
      ),
      ),
    );
  }
}
