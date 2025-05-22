import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(seconds: 3),((){
      AppNavigation.pushReplacementTo(AppRoutesNames.signinScreen);
    }));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignConst.kPrimaryColor,
      body: Center(
        child: Text(
          'Vote Strategy Application',
          style: TextStyle(color: DesignConst.kLighyTextColor),
        ),
      ),
    );
  }
}
