import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import '../view_models/booking_controller.dart';

class BookingConfirmedScreen extends StatelessWidget {
  const BookingConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2F4E9), // Light green background
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 60,
                  color: Color(0xFF2A9D5C), // Green checkmark
                ),
              ),
              const SizedBox(height: 32),
               const CustomText(
                text: 'Booking Confirmed!',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
               CustomText(
                text: 'Your booking has been successfully\nconfirmed. You can view the details in\nyour bookings tab.',
                fontSize: 16,
                color: AppColors.black.withOpacity(0.6),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: controller.backToHome,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                   child: const CustomText(
                    text: 'Back to Home',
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
    );
  }
}
