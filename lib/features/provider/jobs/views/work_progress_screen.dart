import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/core/theme/app_colors.dart';

import '../view_models/work_progress_controller.dart';

class WorkProgressScreen extends StatelessWidget {
  const WorkProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WorkProgressController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Work Progress',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section (White Background)
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      'IN PROGRESS',
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Work Progress',
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w900,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Document your meticulous work. Upload high-quality photos to ensure 100% service satisfaction.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.greyShade,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            
            // Body Section (Grey Background)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Before Photos
                  _buildSectionHeader('Before Photos', true),
                  SizedBox(height: 16.h),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                    children: [
                      // Dummy uploaded image for the first slot
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.brown.shade800, // Placeholder for the actual image
                          borderRadius: BorderRadius.circular(16.r),
                          image: const DecorationImage(
                            // This would be the actual image in a real app.
                            // Falling back to a color if no image is available.
                            image: NetworkImage('https://images.unsplash.com/photo-1584820927498-cafe2c176773?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      _buildAddPhotoBox(controller, 'Before', 1),
                      _buildAddPhotoBox(controller, 'Before', 2),
                      _buildAddPhotoBox(controller, 'Before', 3),
                    ],
                  ),
                  SizedBox(height: 32.h),

                  // After Photos
                  _buildSectionHeader('After Photos', true),
                  SizedBox(height: 16.h),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                    children: [
                      _buildAddPhotoBox(controller, 'After', 0),
                      _buildAddPhotoBox(controller, 'After', 1),
                      _buildAddPhotoBox(controller, 'After', 2),
                      _buildAddPhotoBox(controller, 'After', 3),
                    ],
                  ),
                  SizedBox(height: 32.h),

                  // Task Checklist Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20.w),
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
                        Text(
                          'Task Checklist',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Obx(
                          () => Column(
                            children: List.generate(
                              controller.taskChecklist.length,
                              (index) {
                                final task = controller.taskChecklist[index];
                                return GestureDetector(
                                  onTap: () => controller.toggleTask(index),
                                  child: Padding(
                                    padding: EdgeInsets.only(bottom: 16.h),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          task.isCompleted.value
                                              ? Icons.check_box
                                              : Icons.check_box_outline_blank,
                                          color: task.isCompleted.value
                                              ? AppColors.primary
                                              : AppColors.gery2,
                                          size: 24.sp,
                                        ),
                                        SizedBox(width: 12.w),
                                        Expanded(
                                          child: Text(
                                            task.title,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: AppColors.black.withOpacity(0.8),
                                              height: 1.4,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                  
                  // Mark as Completed Button
                  SizedBox(
                    width: double.infinity,
                    child: MaterialButton(
                      onPressed: controller.markAsCompleted,
                      color: AppColors.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        'Mark as Completed',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isRequired) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        if (isRequired)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              'REQUIRED',
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAddPhotoBox(WorkProgressController controller, String type, int index) {
    return GestureDetector(
      onTap: () => controller.addPhoto(type, index),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gery2.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt_outlined, color: AppColors.greyShade, size: 24.sp),
            SizedBox(height: 8.h),
            Text(
              'ADD PHOTO',
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.greyShade,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
