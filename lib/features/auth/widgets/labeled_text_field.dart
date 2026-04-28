import 'package:flutter/material.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import 'package:service_market_place_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../../global_widgets/custom_text/custom_text.dart';

class LabeledTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final bool isPassword;
  final Widget? prefixIcon;
  final TextInputType keyboardType;
  final TextEditingController? controller;

  const LabeledTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.isPassword = false,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black_04,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          textEditingController: controller,
          hintText: hintText,
          isPassword: isPassword,
          prefixIcon: prefixIcon,
          keyboardType: keyboardType,
          fillColor: AppColors.white,
          fieldBorderColor: AppColors.gery2.withOpacity(0.3),
        ),
      ],
    );
  }
}
