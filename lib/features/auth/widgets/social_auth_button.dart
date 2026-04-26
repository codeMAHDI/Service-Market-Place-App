import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';

class SocialAuthButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;

  const SocialAuthButton({
    super.key,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gery2.withOpacity(0.3)),
          ),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              height: 24,
              width: 24,
            ),
          ),
        ),
      ),
    );
  }
}
