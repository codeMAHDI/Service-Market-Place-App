import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:service_market_place_app/features/profile/view_models/legal_policy_controller.dart';
import 'package:service_market_place_app/global_widgets/custom_loader/custom_loader.dart';
import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';

class LegalPolicyScreen extends StatelessWidget {
  final String title;

  const LegalPolicyScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final LegalPolicyController controller = Get.put(LegalPolicyController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getLegalData(title);
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: title.tr,
        leftIcon: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CustomLoader());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: HtmlWidget(
            controller.content.value.isEmpty
                ? "No information available."
                : controller.content.value,
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
          ),
        );
      }),
    );
  }
}
