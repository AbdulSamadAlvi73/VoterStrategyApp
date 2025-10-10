import 'package:votestrategy/enum/enum_of_access_role.dart';
import 'package:votestrategy/utlis/app_storage.dart';

import '../constant/data_const.dart';

const EnvironmentFlavours currentEnvironment = EnvironmentFlavours.development;

class ApiLinks {
  static Future<void> init({required EnvironmentFlavours environment}) async {
    final userRole = await AppStorage.getValue(DataConst.userRole);
    if (userRole == null) {
      if (environment == EnvironmentFlavours.development) {
        baseURL = _developmentURL;
        baseURLImage = _developmentImageURL;
      } else if (environment == EnvironmentFlavours.production) {
        baseURL = _productionURL;
        baseURLImage = _productionImageURL;
      } else if (environment == EnvironmentFlavours.local) {
        baseURL = _localURL;
        baseURLImage = _localImageURL;
      }
    }else{
      baseURL = "https://faab55.com/voterstrategydashboard/public/${userRole.toString().toLowerCase()}";
    }
  }

  //base URL
  //test base URL
  static late String baseURL;
  static late String baseURLImage;

  static const String _developmentURL =
      "https://faab55.com/voterstrategydashboard/public/api";
  static const String _productionURL =
      'https://faab55.com/voterstrategydashboard/public/api';
  static const String _localURL =
      'https://faab55.com/voterstrategydashboard/public/api';

  static setUrlAccodingToRoll(EnumOfAccessRole role) {
    baseURL =
        "https://faab55.com/voterstrategydashboard/public/${role.name.toLowerCase()}";
  }

  static resetUrl() {
    baseURL = 'https://faab55.com/voterstrategydashboard/public/api';
  }

  //test base Image URL
  static const String _developmentImageURL = "";
  static const String _productionImageURL = '';
  static const String _localImageURL = '';

  // imageUrl
  static final String imagesUrl = '$baseURL/Images/';

  // Socket Url
  static final String socketUrl = '$baseURL/socket';
  static final String auth = 'auth';

  //auth
  static const String login = "/auth/login";
  static const String logout = "https://faab55.com/voterstrategydashboard/public/api/auth/logout";
  static const String register = "/auth/register";
  static const String verifyOtp = "/auth/verify-otp";
  static const String resetPassword = "/auth/reset-password";
  static const String forgetPassword = "/auth/forget-password";

  // profile
  static const String getProfileInformation = "/profile";
  static const String getConstituencies = "/constituency";
  static const String updateProfile = "/profile-update";
  static const String updatePassword = "/password-update";
}

enum EnvironmentFlavours {
  development, //for developers
  production,
  local,
}
