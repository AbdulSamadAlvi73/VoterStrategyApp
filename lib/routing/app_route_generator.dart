import 'package:flutter/material.dart';
import 'package:votestrategy/screens/auth_screen/signin_screen.dart';
import 'package:votestrategy/screens/auth_screen/signup_screen.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/widget/canvass_progess/canvass_progress_screen.dart';
import 'package:votestrategy/screens/main_screens/main_screen.dart';
import 'package:votestrategy/screens/main_screens/home_screen/home_screen.dart';
import 'package:votestrategy/screens/main_screens/metting_screen/widgets/create_meeting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/setting_screen.dart';
import 'package:votestrategy/screens/splash_screen.dart';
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
      case AppRoutesNames.homeScreen:
        return _screenRoute(screen: HomeScreen());
      case AppRoutesNames.mainScreen:
        return _screenRoute(screen: MainScreen());
      case AppRoutesNames.settingScreen:
        return _screenRoute(screen: SettingScreen());
      case AppRoutesNames.createMeetingScreen:
        return _screenRoute(screen: CreateMeetingScreen());
      case AppRoutesNames.canvassProgessScreen:
        return _screenRoute(screen: CanvassProgressScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _screenRoute({Widget? screen}) {
    return MaterialPageRoute(builder: (context) => screen!);
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return const Scaffold(
        body: Center(
          child: Text('Something went wrong',
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'OpenSans',
                  color: Color(0xff2D3139))),
        ),
      );
    });
  }
}
