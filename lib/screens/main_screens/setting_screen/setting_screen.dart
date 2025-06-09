import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/setting_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/tile_box.dart';
import 'package:votestrategy/services/app_images.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class SettingScreen extends StatefulWidget {
  final bool isUserHaveHighAccess;
  const SettingScreen({super.key, this.isUserHaveHighAccess = false});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(SettingProvider());
    super.initState();
  }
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
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.profileSettingScreen, arguments: widget.isUserHaveHighAccess);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.profileSettingSelectedLeadingiconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.profileSettingSelectedLeadingiconImage),
              ),
              AddHeight(0.02),
              
              TileBox(
              title: 'Notification Setting', 
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.notificationSettingScreen, arguments: widget.isUserHaveHighAccess);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.notificationUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.notificationUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),

              if(!widget.isUserHaveHighAccess) ...[
              TileBox(
              title: 'Data Sync Status', 
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.dataSyncSettingScreen);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.dataSyncUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.dataSyncUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              ],


              if(!widget.isUserHaveHighAccess) ...[
              TileBox(
              title: 'Help & Support', 
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.helpAndSupportSettingScreen);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.helpSupportUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.helpSupportUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              ],

              if(!widget.isUserHaveHighAccess) ...[
              TileBox(
              title: 'Logout', 
              onTap: () async{
                await AppStorage.cleanData();
                await Get.deleteAll();
                AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.logoutUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.logoutUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              ],

              if(widget.isUserHaveHighAccess) ...[
                TileBox(
                  title: 'Constituency Settings', 
                  onTap: (){
                    AppNavigation.navigateTo(AppRoutesNames.constituencySettingsScreen);
                  },
                  selectedleading: AppAssetImage(imagePath: AppImages.constituencyUnselectedLeadingIconImage),
                  unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.constituencyUnselectedLeadingIconImage),
                  ) ,
                AddHeight(0.02),
              ],

              if(widget.isUserHaveHighAccess) ...[
              TileBox(
              title: 'Activity Logs', 
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.activelogsSettingScreen);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.activitylogsUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.activitylogsUnselectedLeadingIconImage),
              ),
              AddHeight(0.02),
              ],

              if(widget.isUserHaveHighAccess) ...[
              TileBox(
              title: 'Security', 
              onTap: (){
                AppNavigation.navigateTo(AppRoutesNames.securitySettingScreen);
              },
              selectedleading: AppAssetImage(imagePath: AppImages.securityUnselectedLeadingIconImage),
              unselectedLeadingIcon: AppAssetImage(imagePath: AppImages.securityUnselectedLeadingIconImage),
              ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}