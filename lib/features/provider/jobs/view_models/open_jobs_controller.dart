import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class OpenJob {
  final IconData icon;
  final String price;
  final String estHours;
  final String title;
  final String location;
  final String date;
  final String time;

  OpenJob({
    required this.icon,
    required this.price,
    required this.estHours,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
  });
}

class OpenJobsController extends GetxController {
  // Mock data based on the design
  final List<OpenJob> openJobs = [
    OpenJob(
      icon: Icons.cleaning_services_outlined,
      price: '\$120.00',
      estHours: 'EST. 3 Hours',
      title: 'Deep Cleaning & Sanitization',
      location: 'Location • Downtown Penthouse',
      date: 'Tomorrow',
      time: '09:00 AM',
    ),
    OpenJob(
      icon: Icons.window_outlined,
      price: '\$150.00',
      estHours: 'EST. 4 Hours',
      title: 'Window Pane Polishing',
      location: 'Location • West End Loft',
      date: 'Today',
      time: '02:00 PM',
    ),
    OpenJob(
      icon: Icons.kitchen_outlined,
      price: '\$80.00',
      estHours: 'EST. 2 Hours',
      title: 'Kitchen Cleaning',
      location: 'Location • Eastside Condos',
      date: 'Mar 24',
      time: '02:00 PM',
    ),
  ];

  void acceptJob(OpenJob job) {
    Get.toNamed(AppRoutes.jobDetailsScreen);
  }

  void declineJob(OpenJob job) {
    Get.snackbar('Declined', 'You have declined ${job.title}',
        snackPosition: SnackPosition.BOTTOM);
  }
}
