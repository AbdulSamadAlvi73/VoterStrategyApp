import 'dart:convert';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/models/auth_model/forget_password_model.dart';
import 'package:votestrategy/models/auth_model/log_out_model.dart';
import 'package:votestrategy/utlis/app_storage.dart';

import '../models/auth_model/reset_password_model.dart';
import '../routing/app_navigator.dart';
import '../routing/app_route_names.dart';
import '../services/api_links.dart';
import '../services/api_services.dart';
import '../models/auth_model/login_model.dart';
import 'package:votestrategy/models/auth_model/regsiter_model.dart';
import 'package:votestrategy/models/auth_model/email_confirmation_model.dart';

import '../utlis/helper_functions.dart';

class AuthController {
  Future<LoginModel> loginUser(String email, String password) async {
    try {
      var formData = {'email': email, 'password': password};

      final apiResponse = await ApiService.apiPostRequest(
        ApiLinks.login,
        jsonEncode(formData),
      );
      print("Login responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final loginModel = LoginModel.fromJson(response);
      return loginModel;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<RegsiterModel> regsiterUser(
    String email,
    String password,
    String userName,
    String name,
  ) async {
    try {
      var formData = {
        "name": name,
        "username": userName,
        "email": email,
        "password": password,
        "password_confirmation": password,
      };

      final apiResponse = await ApiService.apiPostRequest(
        ApiLinks.register,
        jsonEncode(formData),
      );
      print("Regsiter User responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final registerModel = RegsiterModel.fromJson(response);
      return registerModel;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<EmailConfirmationModel> emailConfirmation(
    String otp,
    String email,
  ) async {
    try {
      var formData = {'otp': otp};

      final apiResponse = await ApiService.apiPostRequest(
        "${ApiLinks.verifyOtp}/$email",
        jsonEncode(formData),
      );
      print("Email Confirmation responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final emailConfirmation = EmailConfirmationModel.fromJson(response);
      return emailConfirmation;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ResetPasswordModel> resetPassword(
    String otp,
    String email,
    String password,
  ) async {
    try {
      var formData = {"password": password, "password_confirmation": password};

      final apiResponse = await ApiService.apiPostRequest(
        "${ApiLinks.resetPassword}/$email/$otp",
        jsonEncode(formData),
      );

      print("Reset Password responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final resetPasswordModel = ResetPasswordModel.fromJson(response);
      return resetPasswordModel;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ForgetPasswordModel> forgetPassword(String email) async {
    try {
      var formData = {"email": email};

      final apiResponse = await ApiService.apiPostRequest(
        ApiLinks.forgetPassword,
        jsonEncode(formData),
      );

      print("Forget Password responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final resetPasswordModel = ForgetPasswordModel.fromJson(response);
      return resetPasswordModel;
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> logOut() async {
    HelperFunctions.showLoading();
    final email = await AppStorage.getValue(DataConst.email) ?? "";
    final password = await AppStorage.getValue(DataConst.password) ?? "";
    try {
      var formData = {"email": email, "password": password};
      final apiResponse = await ApiService.apiPostRequest(
        ApiLinks.logout,
        jsonEncode(formData),
        isUseForLogout: true
      );

      print("LogOut responce ${apiResponse}");
      final response = jsonDecode(apiResponse);
      final logOutModel = LogOutModel.fromJson(response);
      if (logOutModel.success) {
        HelperFunctions.showNotification(
          logOutModel.message,
          type: ToastificationType.success,
        );
        await Get.deleteAll();
        await AppStorage.cleanData();
        ApiLinks.resetUrl();
        AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
      } else {
        HelperFunctions.showNotification(
          logOutModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }
}
