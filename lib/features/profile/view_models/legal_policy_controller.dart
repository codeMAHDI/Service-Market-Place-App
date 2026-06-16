import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_market_place_app/data/api/api_client.dart';
import 'package:service_market_place_app/data/api/api_url.dart';

class LegalPolicyController extends GetxController {
  var isLoading = false.obs;
  var content = ''.obs;

  Future<void> getLegalData(String title) async {
    isLoading.value = true;
    content.value = '';
    try {
      String endpoint = '';
      String key = '';

      if (title.toLowerCase().contains('about')) {
        endpoint = ApiUrl.aboutUs;
        key = 'aboutUs';
      } else if (title.toLowerCase().contains('privacy')) {
        endpoint = ApiUrl.privacyPolicy;
        key = 'PrivacyPolicy';
      } else if (title.toLowerCase().contains('terms')) {
        endpoint = ApiUrl.termsConditions;
        key = 'TermsConditions';
      }

      if (endpoint.isEmpty) return;

      var response = await ApiClient.getData(endpoint);
      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (jsonResponse['data'] != null) {
          content.value = jsonResponse['data'][key] ?? "No information available.";
        }
      } else {
        content.value = "Failed to load information.";
      }
    } catch (e) {
      debugPrint("Error fetching legal data: $e");
      content.value = "Something went wrong.";
    } finally {
      isLoading.value = false;
    }
  }
}
