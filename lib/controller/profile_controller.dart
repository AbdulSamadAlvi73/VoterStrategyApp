import 'dart:convert';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/models/constituency_model/constituencies_model.dart';
import 'package:votestrategy/models/generic_model.dart';
import 'package:votestrategy/models/profile_model/profile_model.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import '../routing/app_navigator.dart';
import '../services/api_links.dart';
import '../services/api_services.dart';
import '../utlis/helper_functions.dart';

class ProfileController {
  Future<ProfileModel> getProfileInformation() async {
    try {
      final apiResponse = await ApiService.apiGetRequest(
        ApiLinks.getProfileInformation,
      );

      print("Get Profile Information Responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final model = ProfileModel.fromJson(response);
      return model;
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  Future<ConstituenciesModel> getConstituencies() async {
    try {
      final apiResponse = await ApiService.apiGetRequest(
        ApiLinks.getConstituencies,
      );

      print("Get Constituencies Responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final model = ConstituenciesModel.fromJson(response);
      return model;
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  static Future<void> updateProfile({
    required String username,
    required String email,
    required String phoneNumber,
    required String constituencyId,
    required String profilePic,
  }) async {
    HelperFunctions.showLoading();
    try {
      final formData = {
        "username": username,
        "email": email,
        "phone": phoneNumber,
        "constituency_id": constituencyId,
        "profile_pic": profilePic,
      };

      final apiResponse = await ApiService.apiPutRequest(
        ApiLinks.updateProfile,
        jsonEncode(formData),
      );

      print("Update Profile Responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final model = GenericModel.fromJson(response);
      if(model.success){
        HelperFunctions.showNotification(
          "User profile fetched successfully",
          type: ToastificationType.success,
        );
        AppNavigation.goBack();
      }else{
         HelperFunctions.showNotification(
          model.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  static Future<GenericModel> updatePassword({
    required String currentPassword,
    required String newPassword,
    required String confrimPassword,
  }) async {
    HelperFunctions.showLoading();
    try {
      final storPassword = await AppStorage.getValue(DataConst.password);
      if (storPassword != null && storPassword.toString() != currentPassword) {
        HelperFunctions.showNotification(
          "Current password is incorrect",
          type: ToastificationType.error,
        );
        return GenericModel();
      }
      final formData = {
        "current_password": currentPassword,
        "password": newPassword,
        "password_confirmation": confrimPassword,
      };

      final apiResponse = await ApiService.apiPutRequest(
        ApiLinks.updatePassword,
        jsonEncode(formData),
      );

      print("Update Password Responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final model = GenericModel.fromJson(response);
      return model;
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }
}
