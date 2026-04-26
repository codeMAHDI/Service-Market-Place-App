import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/customer_dashboard_controller.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class CustomerDashboardScreen extends StatelessWidget {
  const CustomerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerDashboardController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Obx(() => IndexedStack(
                index: controller.selectedIndex.value,
                children: controller.pages,
              )),
          Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() => CustomBottomNavBar(
                  selectedIndex: controller.selectedIndex.value,
                  onItemSelected: controller.changePage,
                )),
          ),
        ],
      ),
    );
  }
}
