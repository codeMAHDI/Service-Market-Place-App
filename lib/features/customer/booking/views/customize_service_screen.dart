import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import '../view_models/booking_controller.dart';
import '../widgets/add_on_item_card.dart';

class CustomizeServiceScreen extends StatelessWidget {
  const CustomizeServiceScreen({super.key});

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
          text: 'Customize Service',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 200), // Extra padding for bottom sheet
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomText(
                  text: 'Select Add-ons',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
                const SizedBox(height: 8),
                CustomText(
                  text: 'Personalize your clean with specialized\ncare for the areas that need it most.',
                  fontSize: 16,
                  color: AppColors.black.withOpacity(0.6),
                ),
                const SizedBox(height: 32),
                
                const CustomText(
                  text: 'Home Cleaning',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.access_time, color: AppColors.primary, size: 16),
                          SizedBox(width: 8),
                          const CustomText(
                            text: '2-3 hours',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.monetization_on_outlined, color: AppColors.primary, size: 16),
                          SizedBox(width: 8),
                          const CustomText(
                            text: '\$49',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                
                Obx(() => AddOnItemCard(
                      title: 'Fridge Cleaning',
                      price: 15.00,
                      icon: Icons.kitchen_outlined,
                      isSelected: controller.isAddOnSelected('Fridge Cleaning'),
                      onTap: () => controller.toggleAddOn('Fridge Cleaning'),
                    )),
                    
                Obx(() => AddOnItemCard(
                      title: 'Sofa Cleaning',
                      price: 25.00,
                      icon: Icons.chair_outlined,
                      isSelected: controller.isAddOnSelected('Sofa Cleaning'),
                      onTap: () => controller.toggleAddOn('Sofa Cleaning'),
                    )),
                    
                Obx(() => AddOnItemCard(
                      title: 'Bathroom Deep Clean',
                      price: 30.00,
                      icon: Icons.bathtub_outlined,
                      isSelected: controller.isAddOnSelected('Bathroom Deep Clean'),
                      onTap: () => controller.toggleAddOn('Bathroom Deep Clean'),
                    )),
              ],
            ),
          ),
          
          // Bottom Total Sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                        color: AppColors.black,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Add-ons Total',
                        fontSize: 14,
                        color: AppColors.black.withOpacity(0.6),
                      ),
                      Obx(() => CustomText(
                            text: '\$${controller.addOnsTotal.toStringAsFixed(2)}',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          )),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: 'Final Total',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      Obx(() => CustomText(
                            text: '\$${controller.finalTotal.toStringAsFixed(2)}',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          )),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: controller.continueToSchedule,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const CustomText(
                        text: 'Continue to Schedule',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
