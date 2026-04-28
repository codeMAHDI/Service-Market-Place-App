import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import '../view_models/booking_controller.dart';
import '../widgets/provider_info_card.dart';

class ReviewServiceScreen extends StatelessWidget {
  const ReviewServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: const CustomText(
          text: 'Review Service',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProviderInfoCard(),
            const SizedBox(height: 24),
            
            // Schedule Details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
                          SizedBox(width: 12),
                          CustomText(
                            text: 'Date',
                            fontSize: 16,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                      Obx(() => CustomText(
                        text: DateFormat('MMM dd, yyyy').format(controller.selectedDate.value),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.access_time_outlined, color: AppColors.primary, size: 20),
                          SizedBox(width: 12),
                          CustomText(
                            text: 'Time',
                            fontSize: 16,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                      Obx(() => CustomText(
                        text: controller.selectedTime.value,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Payment Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    text: 'Payment Summary',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Base Service',
                        fontSize: 14,
                        color: AppColors.black.withOpacity(0.6),
                      ),
                      CustomText(
                        text: '\$${controller.basePrice.toStringAsFixed(2)}',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Add-ons',
                        fontSize: 14,
                        color: AppColors.black.withOpacity(0.6),
                      ),
                      Obx(() => CustomText(
                        text: '\$${controller.addOnsTotal.toStringAsFixed(2)}',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      )),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: 'Total',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      Obx(() => CustomText(
                        text: '\$${controller.finalTotal.toStringAsFixed(2)}',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      )),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.confirmAndPay,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const CustomText(
                  text: 'Confirm & Pay',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
