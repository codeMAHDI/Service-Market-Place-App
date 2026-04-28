import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../custom_text/custom_text.dart';

import 'customer_nav_controller.dart';
import 'custom_nav_bar.dart';
import 'package:service_market_place_app/features/chat/views/chat_list_screen.dart';
import 'package:service_market_place_app/features/profile/views/profile_screen.dart';

class CustomerNavBar extends StatelessWidget {
  const CustomerNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerNavController());

    final List<Widget> screens = [
      const Center(child: CustomText(text: "Home Screen")),
      const Center(child: CustomText(text: "Bookings Screen")),
      const ChatListScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: Obx(() => screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => CustomNavBar(
          role: 'CUSTOMER',
          selectedIndex: controller.selectedIndex.value,
          onItemSelected: controller.changeIndex,
        ),
      ),
    );
  }
}
