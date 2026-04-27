import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';

import '../view_models/cleaner_profile_setup_controller.dart';

class CleanerProfileSetupScreen extends StatelessWidget {
  const CleanerProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CleanerProfileSetupController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Build your profile',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Let customers know your expertise and\narea',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.greyShade,
                ),
              ),
            ),
            SizedBox(height: 30.h),

            // Profile Photo Upload Widget
            Center(
              child: Stack(
                children: [
                  DottedBorder(
                    options: CircularDottedBorderOptions(
                      color: AppColors.primary,
                      dashPattern: const [6, 4],
                      strokeWidth: 1.5,
                    ),
                    child: Container(
                      width: 100.w,
                      height: 100.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined, color: AppColors.primary, size: 28.sp),
                          SizedBox(height: 4.h),
                          Text(
                            'UPLOAD\nPHOTO',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 9.sp,
                              color: AppColors.greyShade,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4.w,
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.background, width: 2),
                      ),
                      child: Icon(Icons.edit, color: AppColors.white, size: 14.sp),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            // Card 1: Identification & Experience
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.assignment_ind_outlined, color: AppColors.primary, size: 20.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'Identification & Experience',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'National ID (NID) Upload',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: AppColors.black),
                  ),
                  SizedBox(height: 8.h),
                  DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(12.r),
                      color: AppColors.gery2.withOpacity(0.5),
                      dashPattern: const [6, 4],
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.cloud_upload_outlined, color: AppColors.black_04, size: 30.sp),
                          SizedBox(height: 8.h),
                          Text(
                            'Click to upload or drag NID copy',
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp, color: AppColors.black_04),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'PDF, PNG OR JPG (MAX 5MB)',
                            style: TextStyle(fontSize: 10.sp, color: AppColors.gery2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Cleaning Experience',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: AppColors.black),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: TextField(
                      controller: controller.experienceController,
                      decoration: InputDecoration(
                        hintText: 'Experience',
                        hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14.sp),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Card 2: Select Your Skills
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.cleaning_services_outlined, color: AppColors.primary, size: 20.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'Select Your Skills',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Choose types of cleaning services you provide.',
                    style: TextStyle(fontSize: 13.sp, color: AppColors.black_04),
                  ),
                  SizedBox(height: 16.h),
                  Wrap(
                    spacing: 12.w,
                    runSpacing: 12.h,
                    children: controller.allSkills.map((skill) {
                      return Obx(() {
                        final isSelected = controller.selectedSkills.contains(skill);
                        return GestureDetector(
                          onTap: () => controller.toggleSkill(skill),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : AppColors.gery2.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected) ...[
                                  Icon(Icons.check_circle, color: AppColors.white, size: 16.sp),
                                  SizedBox(width: 6.w),
                                ],
                                Text(
                                  skill,
                                  style: TextStyle(
                                    color: isSelected ? AppColors.white : AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      });
                    }).toList(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Confirmation Checkbox
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: Checkbox(
                      value: controller.isConfirmed.value,
                      onChanged: (val) => controller.isConfirmed.value = val ?? false,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                      activeColor: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    "I confirm that the information provided is accurate. I understand that my profile will be visible to potential clients after verification of the submitted documents.",
                    style: TextStyle(fontSize: 12.sp, color: AppColors.black_04, height: 1.4),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),

            // Complete Setup Button
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: controller.completeSetup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Complete Setup',
                      style: TextStyle(color: AppColors.white, fontSize: 16.sp, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8.w),
                    Icon(Icons.arrow_forward, color: AppColors.white, size: 20.sp),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
