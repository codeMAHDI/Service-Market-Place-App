import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_nav_bar/custom_nav_bar.dart';
import 'package:service_market_place_app/features/choose_role/view_models/choose_role_controller.dart';
import '../view_models/customer_dashboard_controller.dart';

class CustomerDashboardScreen extends StatelessWidget {
  const CustomerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CustomerDashboardController>();

    String role = 'Customer';
    if (Get.isRegistered<ChooseRoleController>()) {
      final selectedRole = Get.find<ChooseRoleController>().selectedRole.value;
      if (selectedRole.isNotEmpty) {
        role = selectedRole;
      }
    }

    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Obx(() => IndexedStack(
                index: controller.selectedIndex.value,
                children: controller.pages,
              )),
          Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() => CustomNavBar(
                  role: role,
                  selectedIndex: controller.selectedIndex.value,
                  onItemSelected: controller.changePage,
                )),
          ),
        ],
      ),
    );
  }
}
