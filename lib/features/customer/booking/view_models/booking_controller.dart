import 'package:get/get.dart';
import 'package:service_market_place_app/core/app_routes/app_routes.dart';

class BookingController extends GetxController {
  // State for Book Service Screen
  // Keeping it simple for UI demo
  
  // State for Customize Service Screen (Add-ons)
  var selectedAddOns = <String>[].obs;
  
  final double basePrice = 49.00;
  
  final Map<String, double> addOnPrices = {
    'Fridge Cleaning': 15.00,
    'Sofa Cleaning': 25.00,
    'Bathroom Deep Clean': 30.00,
  };

  // State for Schedule Screen
  var selectedDate = DateTime.now().obs;
  var selectedTime = ''.obs;

  void toggleAddOn(String name) {
    if (selectedAddOns.contains(name)) {
      selectedAddOns.remove(name);
    } else {
      selectedAddOns.add(name);
    }
  }

  bool isAddOnSelected(String name) {
    return selectedAddOns.contains(name);
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void selectTime(String time) {
    selectedTime.value = time;
  }

  double get addOnsTotal {
    double total = 0;
    for (String addOn in selectedAddOns) {
      total += addOnPrices[addOn] ?? 0;
    }
    return total;
  }

  double get finalTotal {
    return basePrice + addOnsTotal;
  }

  void goToSelectAddOns() {
    Get.toNamed(AppRoutes.customizeServiceScreen);
  }

  void continueToSchedule() {
    Get.toNamed(AppRoutes.scheduleServiceScreen);
  }
  
  void continueToReview() {
    if (selectedTime.value.isEmpty) {
      Get.snackbar('Error', 'Please select a time slot', 
        snackPosition: SnackPosition.BOTTOM);
      return;
    }
    Get.toNamed(AppRoutes.reviewServiceScreen);
  }
  
  void confirmAndPay() {
    Get.toNamed(AppRoutes.paymentScreen);
  }
  
  void payNow() {
    Get.offAllNamed(AppRoutes.bookingConfirmedScreen);
  }
  
  void backToHome() {
    Get.offAllNamed(AppRoutes.customerDashboardScreen);
  }
}
