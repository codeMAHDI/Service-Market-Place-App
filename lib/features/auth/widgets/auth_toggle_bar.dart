import 'package:flutter/material.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

class AuthToggleBar extends StatelessWidget {
  final bool isLogin;
  final ValueChanged<bool> onToggle;

  const AuthToggleBar({
    super.key,
    required this.isLogin,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA), // Very light grey background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _buildTab(
            title: 'Login',
            isActive: isLogin,
            onTap: () => onToggle(true),
          ),
          _buildTab(
            title: 'Register',
            isActive: !isLogin,
            onTap: () => onToggle(false),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isActive ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ]
                : [],
          ),
          child: Center(
            child: CustomText(
              text: title,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isActive ? AppColors.primary : AppColors.greyShade,
            ),
          ),
        ),
      ),
    );
  }
}
