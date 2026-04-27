import 'package:get/get.dart';
import 'package:flutter/material.dart';

class RecentEarning {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final String status;

  RecentEarning({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.status,
  });
}

class WeeklyData {
  final String day;
  final double amount; // amount out of max 3k

  WeeklyData(this.day, this.amount);
}

class ProviderEarningsController extends GetxController {
  // Mock Data for the custom bar chart
  final List<WeeklyData> weeklyData = [
    WeeklyData('Mon', 900),
    WeeklyData('Tue', 1200),
    WeeklyData('Wed', 1500),
    WeeklyData('Thu', 1800),
    WeeklyData('Fri', 2200),
    WeeklyData('Sat', 2500),
    WeeklyData('Sun', 2000),
  ];

  // Mock Data for recent earnings
  final List<RecentEarning> recentEarnings = [
    RecentEarning(
      icon: Icons.cleaning_services_outlined,
      title: 'Deep Clean - Residence #402',
      subtitle: 'October 24, 2023 • 4.5 Hours',
      amount: '+\$145.00',
      status: 'COMPLETED',
    ),
    RecentEarning(
      icon: Icons.window_outlined,
      title: 'Exterior Window Polishing',
      subtitle: 'October 22, 2023 • 2.0 Hours',
      amount: '+\$85.00',
      status: 'COMPLETED',
    ),
    RecentEarning(
      icon: Icons.sanitizer_outlined,
      title: 'Commercial Office Sanitization',
      subtitle: 'October 21, 2023 • 3.0 Hours',
      amount: '+\$90.45',
      status: 'COMPLETED',
    ),
  ];

  void withdrawFunds() {
    Get.snackbar('Withdraw', 'Withdraw Funds action clicked.');
  }

  void viewAllHistory() {
    Get.snackbar('History', 'View All History clicked.');
  }
}
