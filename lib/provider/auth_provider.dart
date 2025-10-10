import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/arguments/main_screen_arg.dart';
import 'package:votestrategy/arguments/otp_screen_arg.dart';
import 'package:votestrategy/arguments/reset_password_screen_arg.dart';
import 'package:votestrategy/controller/auth_controller.dart';
import 'package:votestrategy/enum/enum_of_access_role.dart';
import 'package:votestrategy/models/auth_model/email_confirmation_model.dart';
import 'package:votestrategy/models/auth_model/forget_password_model.dart';
import 'package:votestrategy/models/auth_model/login_model.dart';
import 'package:votestrategy/models/auth_model/regsiter_model.dart';
import 'package:votestrategy/models/auth_model/reset_password_model.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/services/api_links.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import 'package:votestrategy/utlis/helper_functions.dart';

class AuthProvider extends GetxController {
  TextEditingController userController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confrimPasswordController = TextEditingController();

  AuthController _controller = AuthController();

  Future<void> loginIn() async {
    final validation = _validate(isEmail: true);

    if (!validation) {
      return;
    }

    // now show Loading And hit login api
    HelperFunctions.showLoading();
    try {
      LoginModel loginModel = await _controller.loginUser(
        emailController.text,
        passwordController.text,
      );
      if (loginModel.success) {
        await AppStorage.storeUserData(
          loginModel,
          password: passwordController.text,
        );
        HelperFunctions.showNotification(
          loginModel.message,
          type: ToastificationType.success,
        );
        if (loginModel.role == EnumOfAccessRole.VOTER.name.toLowerCase()) {
          ApiLinks.setUrlAccodingToRoll(EnumOfAccessRole.VOTER);
          AppNavigation.pushReplacementTo(
            AppRoutesNames.mainScreen,
            arguments: MainScreenArg(isUserHaveHighAccess: false),
          );
        } else if (loginModel.role ==
            EnumOfAccessRole.CANVAS.name.toLowerCase()) {
          ApiLinks.setUrlAccodingToRoll(EnumOfAccessRole.CANVAS);
          AppNavigation.pushReplacementTo(
            AppRoutesNames.mainScreen,
            arguments: MainScreenArg(isUserHaveHighAccess: true),
          );
        } else {
          AppNavigation.pushReplacementTo(
            AppRoutesNames.mainScreen,
            arguments: MainScreenArg(isUserHaveHighAccess: true),
          );
        }
      } else {
        HelperFunctions.showNotification(
          loginModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  Future<void> signUp() async {
    final validation = _validate(
      isEmail: true,
      isPassword: true,
      isConfrimPassword: true,
    );

    if (!validation) {
      return;
    }

    HelperFunctions.showLoading();
    try {
      RegsiterModel regsiterModel = await _controller.regsiterUser(
        emailController.text,
        passwordController.text,
        userController.text,
        nameController.text,
      );

      if (regsiterModel.success) {
        AppNavigation.navigateTo(
          AppRoutesNames.otpScreen,
          arguments: OtpScreenArg(isUseForResetPassword: false),
        );
      } else {
        HelperFunctions.showNotification(
          regsiterModel.message.isEmpty
              ? "The email has already been taken."
              : regsiterModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  Future<void> emailConfirmation(String otp, bool isUseForResetPassword) async {
    HelperFunctions.showLoading();
    try {
      EmailConfirmationModel emailConfirmationModel = await _controller
          .emailConfirmation(otp, emailController.text);

      if (emailConfirmationModel.success) {
        if (isUseForResetPassword) {
          HelperFunctions.showNotification(
            emailConfirmationModel.message,
            type: ToastificationType.success,
          );
          AppNavigation.navigateTo(
            AppRoutesNames.resetPasswordScreen,
            arguments: ResetPasswordScreenArg(otp: otp),
          );
        } else {
          HelperFunctions.showNotification(
            emailConfirmationModel.message,
            type: ToastificationType.success,
          );
          AppNavigation.pushReplacementTo(
            AppRoutesNames.mainScreen,
            arguments: MainScreenArg(isUserHaveHighAccess: false),
          );
        }
      } else {
        HelperFunctions.showNotification(
          emailConfirmationModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  Future<void> forgetPassword() async {
    final validation = _validate(isEmail: true);

    if (!validation) {
      return;
    }

    HelperFunctions.showLoading();
    try {
      ForgetPasswordModel forgetPasswordModel = await _controller
          .forgetPassword(emailController.text);

      if (forgetPasswordModel.success) {
        HelperFunctions.showNotification(
          forgetPasswordModel.message,
          type: ToastificationType.success,
        );
        AppNavigation.navigateTo(
          AppRoutesNames.otpScreen,
          arguments: OtpScreenArg(isUseForResetPassword: true),
        );
      } else {
        HelperFunctions.showNotification(
          forgetPasswordModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  Future<void> resetPassword(String otp) async {
    final validation = _validate(isPassword: true, isConfrimPassword: true);

    if (!validation) {
      return;
    }

    HelperFunctions.showLoading();
    try {
      ResetPasswordModel resetPasswordModel = await _controller.resetPassword(
        otp,
        emailController.text,
        passwordController.text,
      );

      if (resetPasswordModel.success) {
        HelperFunctions.showNotification(
          resetPasswordModel.message,
          type: ToastificationType.success,
        );
        AppNavigation.pushReplacementTo(AppRoutesNames.signinScreen);
      } else {
        HelperFunctions.showNotification(
          resetPasswordModel.message,
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      HelperFunctions.closeAllLoading();
    }
  }

  bool _validate({
    bool isPassword = false,
    bool isConfrimPassword = false,
    bool isEmail = false,
    bool isUserName = false,
  }) {
    String validationText = 'All fields are required.';

    if (isUserName) {
      if (userController.text.isEmpty || nameController.text.isEmpty) {
        HelperFunctions.showNotification(
          validationText,
          type: ToastificationType.error,
        );
        return false;
      }
    }

    if (isEmail) {
      String value = emailController.text;
      if (value.trim().isEmpty) {
        HelperFunctions.showNotification(
          validationText,
          type: ToastificationType.error,
        );
        return false;
      }
      final sanitizedValue = value.replaceAll(RegExp(r'\s+'), '').trim();
      final RegExp regex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$',
        caseSensitive: false,
      );
      if (!regex.hasMatch(sanitizedValue)) {
        HelperFunctions.showNotification(
          'Invalid email',
          type: ToastificationType.error,
        );
        return false;
      }
    }

    if (isPassword) {
      String value = passwordController.text;
      // check if Password is Empty
      if (passwordController.text.isEmpty) {
        HelperFunctions.showNotification(
          validationText,
          type: ToastificationType.error,
        );
        return false;
      }

      // Check for at least one uppercase letter
      final upperCaseRegex = RegExp(r'[A-Z]');
      final lowerCaseRegex = RegExp(r'[a-z]');

      // Check for at least one special character (non-alphanumeric)
      final specialCharacterRegex = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
      // Check for at least one digit
      final digitRegex = RegExp(r'[0-9]');

      if (value.trim().length < 6) {
        HelperFunctions.showNotification(
          'Password minimum length is 6',
          type: ToastificationType.error,
        );
        return false;
      } else if (!upperCaseRegex.hasMatch(value.trim())) {
        HelperFunctions.showNotification(
          'Password must have at least one uppercase',
          type: ToastificationType.error,
        );
        return false;
      } else if (!lowerCaseRegex.hasMatch(value.trim())) {
        HelperFunctions.showNotification(
          'Password must have at least one lowercase',
          type: ToastificationType.error,
        );
        return false;
      } else if (!specialCharacterRegex.hasMatch(value.trim())) {
        HelperFunctions.showNotification(
          'Password must have at least one special character',
          type: ToastificationType.error,
        );
        return false;
      } else if (!digitRegex.hasMatch(value.trim())) {
        HelperFunctions.showNotification(
          'Password must have at least one number',
          type: ToastificationType.error,
        );
        return false;
      }
    }

    if (isConfrimPassword && confrimPasswordController.text.trim().isNotEmpty) {
      String value = confrimPasswordController.text;
      // check if confrim Password is Empty
      if (confrimPasswordController.text.isEmpty) {
        HelperFunctions.showNotification(
          validationText,
          type: ToastificationType.error,
        );
        return false;
      }
      if (value != passwordController.text) {
        HelperFunctions.showNotification(
          'Confrim Password didn\'t match',
          type: ToastificationType.error,
        );
        return false;
      }
    }

    return true;
  }
}
