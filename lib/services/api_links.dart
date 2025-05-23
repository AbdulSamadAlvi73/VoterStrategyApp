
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

  static const String _developmentURL = "https://backend.dispatchpro.us/api/v1";
  static const String _productionURL = 'https://backend.dispatchpro.us/api/v1';
  static const String _localURL = '';

  //test base Image URL
  static const String _developmentImageURL = "";
  static const String _productionImageURL = '';
  static const String _localImageURL = '';

  // imageUrl
  static final String imagesUrl = '$baseURL/Images/';

  // Socket Url
  static final String socketUrl = '$baseURL/socket';



  static const String signIn = "/login";
  static const String signOut = "/logout";

  static const String getUserDetails = "/mobile-driver/me";

  static const String getUserWallet = "/mobile-driver/wallet";
  static const String getTodayJobs = "/mobile-driver/job-list/today";
  static const String getCompletedJobs = "/mobile-driver/completed-jobs";
  static const String bookingUpdate = "/mobile-driver/booking-update/";
  static const String onlineOfflineUpdate = "/mobile-driver/update-status";
  static const String createbooking = "/mobile-driver/create-booking";
  static const String acceptBooking = "/mobile-driver/accept-booking/";
  static const String getFollowOnJob = "/mobile-driver/job-follow-on";
  static const String poolJobs = "/mobile-driver/job-pool";
  static const String walletHistory = "/mobile-driver/wallet/history";
  static const String addReview = "/mobile-driver/reviews";
  static const String ongoingjobs = "/mobile-driver/ongoing-job";
  static const String getNotifications = "/mobile-driver/notifications";

  

}

enum EnvironmentFlavours {
  development, //for developers
  production,
  local,
}