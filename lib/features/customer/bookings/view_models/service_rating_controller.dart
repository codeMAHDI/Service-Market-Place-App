import 'package:get/get.dart';

class ServiceRatingController extends GetxController {
  // Observable variables
  var selectedStars = 4.obs;
  
  final List<String> tags = [
    'Punctuality',
    'Attention to Detail',
    'Eco-Products',
    'Communication',
    'Organization',
  ];
  
  var selectedTags = <String>['Punctuality'].obs;

  // Methods
  void updateStars(int index) {
    selectedStars.value = index + 1;
  }

  void toggleTag(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
  }

  void submitReview() {
    // Submit Rating logic here
    Get.back();
    Get.snackbar(
      'Success',
      'Review submitted successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor, // using primary color or green
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }
}
