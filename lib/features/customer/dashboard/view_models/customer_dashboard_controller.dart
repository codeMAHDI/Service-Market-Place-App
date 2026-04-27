import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../home/views/customer_home_screen.dart';
import 'package:service_market_place_app/features/profile/views/profile_screen.dart';
import 'package:service_market_place_app/features/customer/bookings/views/customer_bookings_screen.dart';
import 'package:service_market_place_app/features/chat/views/chat_list_screen.dart';

class CustomerDashboardController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Widget> pages = [
    const CustomerHomeScreen(),
    const CustomerBookingsScreen(),
    const ChatListScreen(),
    const ProfileScreen(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}
