import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/services/image_service/app_images.dart';

import '../arguments/main_screen_arg.dart';
import '../enum/enum_of_access_role.dart';
import '../utlis/app_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(seconds: 3), (() async {
      AppNavigation.pushReplacementTo(AppRoutesNames.signinScreen);
      await isUserLogin();
    }));
    super.initState();
  }

  Future<void> isUserLogin() async {
    final String? token = await AppStorage.getValue(DataConst.jWToken);

    log('Token value: $token'); // Debug log
    if (token != null && token.isNotEmpty) {
      final String role = await AppStorage.getValue(DataConst.userRole);
      if (role == EnumOfAccessRole.VOTER.name.toLowerCase()) {
        AppNavigation.pushReplacementTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: false),
        );
      } else {
        AppNavigation.pushReplacementTo(
          AppRoutesNames.mainScreen,
          arguments: MainScreenArg(isUserHaveHighAccess: true),
        );
      }
    } else {
      AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ListTile(
          leading: AppAssetImage(imagePath: AppImages.appLogo),
          title: Text(
            'Vote Strategy Application',
            style: TextStyle(color: DesignConst.kDarkTextColor),
          ),
        ),
      ),
    );
  }
}
