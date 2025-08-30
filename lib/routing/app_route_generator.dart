import 'package:flutter/material.dart';
import 'package:votestrategy/arguments/main_screen_arg.dart';
import 'package:votestrategy/arguments/otp_screen_arg.dart';
import 'package:votestrategy/arguments/reset_password_screen_arg.dart';
import 'package:votestrategy/screens/auth_screens/forget_pasword_screen.dart';
import 'package:votestrategy/screens/auth_screens/otp_screen/otp_screen.dart';
import 'package:votestrategy/screens/auth_screens/reset_password_screen.dart';
import 'package:votestrategy/screens/auth_screens/signin_screen.dart';
import 'package:votestrategy/screens/auth_screens/signup_screen.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/widget/canvass_progess/canvass_progress_screen.dart';
import 'package:votestrategy/screens/main_screens/main_screen.dart';
import 'package:votestrategy/screens/main_screens/home_screen/home_screen.dart';
import 'package:votestrategy/screens/main_screens/metting_screen/widgets/create_meeting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/active_logs_setting/active_logs_setting.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/constituency_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/data_sync_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/help__and_support_setting_screen/help_and_support_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/notification_setting_screen/notification_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/profile_setting_screen/profile_setting_screen.dart';
import 'package:votestrategy/screens/splash_screen.dart';
import '../screens/main_screens/setting_screen/widget/security_setting_screen.dart';
import 'app_route_names.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash
      case AppRoutesNames.initial:
        return _screenRoute(screen: const SplashScreen());
      case AppRoutesNames.signupScreen:
        return _screenRoute(screen: SignupScreen());
      case AppRoutesNames.signinScreen:
        return _screenRoute(screen: SigninScreen());
      case AppRoutesNames.forgotPasswordScreen:
        return _screenRoute(screen: ForgetPaswordScreen());
      case AppRoutesNames.resetPasswordScreen:
        return _screenRoute(screen: ResetPaswordScreen(resetPasswordScreenArg: settings.arguments as ResetPasswordScreenArg,));
      case AppRoutesNames.homeScreen:
        return _screenRoute(screen: HomeScreen());
      case AppRoutesNames.mainScreen:
        return _screenRoute(screen: MainScreen(mainScreenArg: settings.arguments as MainScreenArg),);
      case AppRoutesNames.otpScreen:
        return _screenRoute(screen: OtpScreen(otpScreenArg: settings.arguments as OtpScreenArg),);
      case AppRoutesNames.settingScreen:
        return _screenRoute(screen: SettingScreen());
      case AppRoutesNames.createMeetingScreen:
        return _screenRoute(screen: CreateMeetingScreen());
      case AppRoutesNames.canvassProgessScreen:
        return _screenRoute(screen: CanvassProgressScreen());
      case AppRoutesNames.profileSettingScreen:
        return _screenRoute(screen: ProfileSettingScreen(isUserHaveHighAccess: settings.arguments as bool,));
      case AppRoutesNames.notificationSettingScreen:
        return _screenRoute(screen: NotificationSettingScreen(isUserHaveHighAccess: settings.arguments as bool,));
      case AppRoutesNames.dataSyncSettingScreen:
        return _screenRoute(screen: DataSyncSettingScreen());
      case AppRoutesNames.helpAndSupportSettingScreen:
        return _screenRoute(screen: HelpAndSupportSettingScreen());
      case AppRoutesNames.activelogsSettingScreen:
        return _screenRoute(screen: ActiveLogsSetting());
      case AppRoutesNames.securitySettingScreen:
        return _screenRoute(screen: SecuritySettingScreen());
      case AppRoutesNames.constituencySettingsScreen:
        return _screenRoute(screen: ConstituencySettingScreen());
        
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _screenRoute({Widget? screen}) {
    return MaterialPageRoute(
      builder: (context) => screen!,
    );
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return const Scaffold(
          body: Center(
            child: Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: 'OpenSans',
                color: Color(0xff2D3139),
              ),
            ),
          ),
        );
      },
    );
  }
}
