import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/profile_screen_provider.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/profile_setting_screen/widget/high_access_user_profile_setting_screen.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/profile_setting_screen/widget/low_access_user_profile_setting_screen.dart';

import '../../../../../constant/design_const.dart';

class ProfileSettingScreen extends StatefulWidget {
  final bool isUserHaveHighAccess;
  const ProfileSettingScreen({super.key, required this.isUserHaveHighAccess});

  @override
  State<ProfileSettingScreen> createState() => _ProfileSettingScreenState();
}

class _ProfileSettingScreenState extends State<ProfileSettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Get.put(ProfileScreenProvider());
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    Get.delete<ProfileScreenProvider>();
  }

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
        child: GetBuilder<ProfileScreenProvider>(
          builder: (get) {
            if (get.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              child: Builder(
                builder: (context) {
                  if (widget.isUserHaveHighAccess) {
                    return HighAccessUserProfileSettingScreen(model: get.user);
                  } else {
                    return LowAccessUserProfileSettingScreen(model: get.user);
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
