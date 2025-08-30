
const EnvironmentFlavours currentEnvironment = EnvironmentFlavours.development;
class ApiLinks {
  static void init({
    required EnvironmentFlavours environment,
  }) {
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
  }

  //base URL
  //test base URL
  static late final String baseURL;
  static late final String baseURLImage;

  static const String _developmentURL = "https://faab55.com/voterstrategydashboard/public/api";
  static const String _productionURL = 'https://faab55.com/voterstrategydashboard/public/api';
  static const String _localURL = 'https://faab55.com/voterstrategydashboard/public/api';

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
  static const String logout = "/auth/logout";
  static const String register = "/auth/register";
  static const String verifyOtp = "/auth/verify-otp";
  static const String resetPassword = "/auth/reset-password";
  static const String forgetPassword = "/auth/forget-password";
}

enum EnvironmentFlavours {
  development, //for developers
  production,
  local,
}