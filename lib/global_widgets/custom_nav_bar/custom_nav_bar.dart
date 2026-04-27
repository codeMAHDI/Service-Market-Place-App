import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_icons/app_icons.dart';

import 'nav_bar_item.dart';

class CustomNavBar extends StatelessWidget {
  final String role; // e.g. "CUSTOMER" or "CLEANER"
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomNavBar({
    super.key,
    required this.role,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isCustomer = role.toUpperCase() == 'CUSTOMER';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
        border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavBarItem(
            iconPath: AppIcons.home,
            label: 'Home',
            isSelected: selectedIndex == 0,
            onTap: () => onItemSelected(0),
          ),
          if (isCustomer)
            NavBarItem(
              iconPath: AppIcons.bookingSvg,
              label: 'Bookings',
              isSelected: selectedIndex == 1,
              onTap: () => onItemSelected(1),
            )
          else
            NavBarItem(
              iconPath: AppIcons.earningNavBar,
              label: 'Earning',
              isSelected: selectedIndex == 1,
              onTap: () => onItemSelected(1),
            ),
          NavBarItem(
            iconPath: AppIcons.chatNavBar,
            label: 'Chat',
            isSelected: selectedIndex == 2,
            onTap: () => onItemSelected(2),
          ),
          NavBarItem(
            iconPath: AppIcons.profile,
            label: 'Profile',
            isSelected: selectedIndex == 3,
            onTap: () => onItemSelected(3),
          ),
        ],
      ),
    );
  }
}
