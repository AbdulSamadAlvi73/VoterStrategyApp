import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/tile_box.dart';
import 'package:votestrategy/services/app_images.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Settings',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TileBox(
              title: 'Profile Setting', 
              onTap: (){},
              selectedleading: AppAssetImage(imagePath: AppImages.profileSettingSelectedLeadingiconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.profileSettingSelectedLeadingiconImage),
              ),
              AddHeight(0.02),
              TileBox(
              title: 'Notification Setting', 
              onTap: (){},
              selectedleading: AppAssetImage(imagePath: AppImages.notificationUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.notificationUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              TileBox(
              title: 'Constituency Settings', 
              onTap: (){},
              selectedleading: AppAssetImage(imagePath: AppImages.constituencyUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.constituencyUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              TileBox(
              title: 'Activity Logs', 
              onTap: (){},
              selectedleading: AppAssetImage(imagePath: AppImages.activitylogsUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.activitylogsUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              TileBox(
              title: 'Security', 
              onTap: (){},
              selectedleading: AppAssetImage(imagePath: AppImages.securityUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.securityUnselectedLeadingIconImage),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
}