import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';

import '../view_models/job_details_controller.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JobDetailsController>();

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
        title: CustomText(
          text: 'Job Details',
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomText(
                      text: 'NEW REQUEST',
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  CustomText(
                    text: 'Deep Cleaning',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: AppColors.primary, size: 16.sp),
                      SizedBox(width: 4.w),
                      CustomText(
                        text: 'Location • Downtown Penthouse',
                        fontSize: 12.sp,
                        color: AppColors.greyShade,
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  CustomText(
                    text: 'ESTIMATED PAYOUT',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.greyShade,
                  ),
                  SizedBox(height: 4.h),
                  CustomText(
                    text: '\$185.00',
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoColumn(Icons.access_time_outlined, 'Duration', '4.5\nHours'),
                      _buildInfoColumn(Icons.calendar_today_outlined, 'Date', 'Mar 24,\n2026'),
                      _buildInfoColumn(Icons.map_outlined, 'Distance', '1.2 miles\n'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Special Instructions Card
            Row(
              children: [
                Icon(Icons.assignment_outlined, color: AppColors.primary, size: 20.sp),
                SizedBox(width: 8.w),
                CustomText(
                  text: 'Special Instructions',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: CustomText(
                text: '"Please focus on the kitchen and master bath. The kitchen floors need extra attention near the pantry. Use only eco-friendly cleaners on the master bath marble."',
                fontSize: 14.sp,
                color: AppColors.black.withOpacity(0.7),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(height: 30.h),

            // Customer
            CustomText(
              text: 'CUSTOMER',
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.greyShade,
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 24.r,
                            backgroundColor: AppColors.gery2.withOpacity(0.3),
                            child: Icon(Icons.person, color: AppColors.greyShade, size: 28.sp),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 14.w,
                              height: 14.w,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.white, width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 16.w),
                      CustomText(
                        text: 'Elena Richardson',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: double.infinity,
                    child: MaterialButton(
                      onPressed: controller.contactCustomer,
                      color: AppColors.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline, color: AppColors.white, size: 18.sp),
                          SizedBox(width: 8.w),
                           CustomText(
                             text: 'Contact Customer',
                             fontSize: 14.sp,
                             fontWeight: FontWeight.bold,
                             color: AppColors.white,
                           ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            // Service Checklist
            CustomText(
              text: 'SERVICE CHECKLIST',
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.greyShade,
            ),
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: controller.checklist.map((item) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Row(
                      children: [
                        Icon(
                          item.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: item.isCompleted ? AppColors.primary : AppColors.greyShade,
                          size: 20.sp,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: CustomText(
                            text: item.title,
                            fontSize: 14.sp,
                            color: item.isCompleted ? AppColors.black : AppColors.greyShade,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 30.h),

            // Earnings Estimate
            CustomText(
              text: 'EARNINGS ESTIMATE',
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.greyShade,
            ),
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  _buildEstimateRow('Base Rate', '\$89.00'),
                  SizedBox(height: 12.h),
                  _buildEstimateRow('Sofa Add-on', '\$25.00'),
                  SizedBox(height: 12.h),
                  _buildEstimateRow('Service Fee', '\$5.00'),
                  SizedBox(height: 16.h),
                  Divider(color: AppColors.gery2.withOpacity(0.3)),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Total',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      CustomText(
                        text: '\$119.00',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h), // Extra space for scrolling
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: MaterialButton(
                  onPressed: controller.declineJob,
                  color: AppColors.background,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: CustomText(
                    text: 'Decline',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: MaterialButton(
                  onPressed: controller.acceptJob,
                  color: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: CustomText(
                    text: 'Accept',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 16.sp),
        ),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: title,
              fontSize: 10.sp,
              color: AppColors.greyShade,
            ),
            SizedBox(height: 2.h),
            CustomText(
              text: value,
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEstimateRow(String title, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: title,
          fontSize: 14.sp,
          color: AppColors.greyShade,
        ),
        CustomText(
          text: amount,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      ],
    );
  }
}
