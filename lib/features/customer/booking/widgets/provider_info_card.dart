import 'package:flutter/material.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/utils/app_images/app_images.dart';

class ProviderInfoCard extends StatelessWidget {
  const ProviderInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gery2.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset(
              AppImages.premiumBarberShop, // Will use placeholder image or if there is a profile image
              height: 80,
              width: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NewUser',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Premium House Clean',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.greyShade,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.orange, size: 14),
                    const Icon(Icons.star, color: AppColors.orange, size: 14),
                    const Icon(Icons.star, color: AppColors.orange, size: 14),
                    const Icon(Icons.star, color: AppColors.orange, size: 14),
                    const Icon(Icons.star_border, color: AppColors.orange, size: 14),
                    const SizedBox(width: 4),
                    const Text(
                      '3.4',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(4 reviews)',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.greyShade,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
