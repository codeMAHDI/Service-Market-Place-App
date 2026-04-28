import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';
import '../view_models/booking_controller.dart';

import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomRoyelAppbar(
        titleName: 'Payment',
        leftIcon: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Image.asset(
                  AppImages.paymentImage,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.payNow,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const CustomText(
                  text: 'Pay Now',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
