import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/arguments/main_screen_arg.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import 'package:votestrategy/utlis/helper_functions.dart';

class AuthProvider extends GetxController {
  loginIn(String email, String password) async {
    final isEmailValidate = _validate(email, isEmail: true);
    if (!isEmailValidate) {
      return;
    }
    // final isPasswordValidate = _validate(password, isPassword: true);
    // if (!isPasswordValidate) {
    //   return;
    // }
    try {
      // final highAccessUserKey = await AppStorage.getValue(
      //   DataConst.khighAccessUserSignInKey,
      // );
      if (email == 'admin@gmail.com') {
        AppNavigation.navigateTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: true),
        );
      } else {
        AppNavigation.pushReplacementTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: false),
        );
      }
    } catch (e) {
      print('e');
    }
  }

  signUp({required String name, required String email, required String password, required String confrimPassword}) async {
    try {
      if (email == 'admin@gmail.com') {
        await AppStorage.setValue(DataConst.khighAccessUserSignInKey, email);
        AppNavigation.navigateTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: true),
        );
      } else {
        AppNavigation.navigateTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: false),
        );
      }
    } catch (e) {
      print('e');
    }
  }

  bool _validate(
    String? value, {
    bool isPassword = false,
    bool isPhoneNumber = false,
    bool isEmail = false,
  }) {
    String validationText = 'This field is required.';

    if (value == null || value.trim().isEmpty) {
      HelperFunctions.showNotification(
        validationText,
        type: ToastificationType.error,
      );
      return false;
    } else if (isEmail && value.trim().isNotEmpty) {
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
} else if (isPassword && value.trim().isNotEmpty) {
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
    } else if (isPhoneNumber && value.trim().isNotEmpty) {
      final RegExp numberRegExp = RegExp(r'^[0-9]*$');
      if (!numberRegExp.hasMatch(value.trim())) {
        HelperFunctions.showNotification(
          'Invalid phone number',
          type: ToastificationType.error,
        );
        return false;
      }
    }
    return true;
  }
}
