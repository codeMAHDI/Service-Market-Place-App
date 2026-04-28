import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

import 'package:service_market_place_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';

class LegalPolicyScreen extends StatelessWidget {
  final String title;

  const LegalPolicyScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomRoyelAppbar(
        titleName: 'Privacy Policy',
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            _buildParagraph(1),
            _buildParagraph(2),
            _buildParagraph(3),
            _buildParagraph(4),
            _buildParagraph(5),
          ],
        ),
      ),
    );
  }

  Widget _buildParagraph(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: '$index. ',
            fontSize: 14,
            color: AppColors.black,
          ),
          Expanded(
            child: CustomText(
              text: 'Lorem ipsum dolor sit amet consectetur. Imperdiet iaculis convallis bibendum massa id elementum consectetur neque mauris.',
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
