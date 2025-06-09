import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/profile_setting_screen/widget/high_access_user_profile_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/profile_setting_screen/widget/low_access_user_profile_setting_screen.dart';

import '../../../../../constant/design_const.dart';

class ProfileSettingScreen extends StatelessWidget {
  final bool isUserHaveHighAccess;
  const ProfileSettingScreen({super.key, required this.isUserHaveHighAccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Profile Setting',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: Builder(
            builder: (context){
              if (isUserHaveHighAccess) {
                return HighAccessUserProfileSettingScreen();
              }else{
                return LowAccessUserProfileSettingScreen();
              }
            }
            ),
        ),
      ),
    );
  }
}
