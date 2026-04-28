import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/customer_home_controller.dart';
import '../widgets/home_header.dart';
import '../widgets/service_bookings_card.dart';
import '../widgets/trusted_services_section.dart';
import '../widgets/book_again_card.dart';
import '../widgets/specialized_care_section.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller is initialized via CustomerDashboardBinding or CustomerHomeBinding
    Get.find<CustomerHomeController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(),
              SizedBox(height: 24),
              ServiceBookingsCard(),
              SizedBox(height: 32),
              TrustedServicesSection(),
              SizedBox(height: 24),
              BookAgainCard(),
              SizedBox(height: 32),
              SpecializedCareSection(),
              SizedBox(height: 100), // Padding for Bottom Nav Bar
            ],
          ),
        ),
      ),
    );
  }
}
