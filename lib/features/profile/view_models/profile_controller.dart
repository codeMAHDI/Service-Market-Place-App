import 'dart:convert';
import 'package:get/get.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:service_market_place_app/data/api/api_client.dart';
import 'package:service_market_place_app/data/api/api_url.dart';
import 'package:service_market_place_app/features/profile/models/profile_model.dart';

import '../../../data/local/shared_prefe.dart';
import '../../../utils/app_const/app_const.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var profileModel = Rxn<ProfileModel>();
  var userRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  Future<void> getProfile() async {
    isLoading.value = true;
    try {
      // Decode Token for Role
      String? token = await SharePrefsHelper.getString(AppConstants.bearerToken);
      if (token != null && token.isNotEmpty) {
        Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
        userRole.value = decodedToken['role'] ?? '';
      }

      var response = await ApiClient.getData(ApiUrl.myProfile);

      var jsonResponse = response.body != null ? (response.body is String ? jsonDecode(response.body) : response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (jsonResponse['data'] != null) {
          profileModel.value = ProfileModel.fromJson(jsonResponse['data']);
        }
      } else {
        print("Error fetching profile: ${jsonResponse['message']}");
      }
    } catch (e) {
      print("Exception in getProfile: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
