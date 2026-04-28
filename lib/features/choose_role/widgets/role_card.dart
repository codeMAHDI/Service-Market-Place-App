import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../view_models/choose_role_controller.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

class RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget iconWidget;
  final VoidCallback onTap;
  final String role;
  final ChooseRoleController controller;

  const RoleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconWidget,
    required this.onTap,
    required this.role,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedRole.value == role;
      
      return GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.dotLight,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                iconWidget,
                const SizedBox(height: 16),
                CustomText(
                  text: title,
                  fontSize: 18,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
                const SizedBox(height: 8),
                CustomText(
                  text: subtitle,
                  fontSize: 14,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  color: AppColors.greyShade,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
