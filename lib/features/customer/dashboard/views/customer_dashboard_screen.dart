import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_nav_bar/custom_nav_bar.dart';
import 'package:service_market_place_app/features/choose_role/view_models/choose_role_controller.dart';
import '../view_models/customer_dashboard_controller.dart';

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:service_market_place_app/global_widgets/custom_dialog/custom_dialog.dart';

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

    return WillPopScope(
      onWillPop: () async {
        if (controller.selectedIndex.value > 0) {
          controller.changePage(controller.selectedIndex.value - 1);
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
      ),
    );
  }
}
