import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/canvass_screen.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/communication_screen.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/send_sms_screen.dart';
import 'package:votestrategy/screens/main_screens/metting_screen/meeting_screen.dart';
import 'package:votestrategy/screens/main_screens/vote_data_screen/vote_data_screen.dart';
import 'package:votestrategy/services/app_images.dart';

import '../../constant/design_const.dart';
import 'home_screen/home_screen.dart';
import 'setting_screen/setting_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

    List<Widget> widgetOptions = <Widget>[
      const HomeScreen(),
      const VoteDataScreen(),
      const CanvassScreen(),
      const MeetingScreen(),
      const SendSmsScreen(),
      const SettingScreen(),
    ];
  
 void onItemTapped(int index) {
      selectedIndex = index;
      setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: widgetOptions[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: DesignConst.kScreenBackgroundColor,
        unselectedLabelStyle: Theme.of(context).textTheme.labelSmall,
        selectedLabelStyle: Theme.of(context).textTheme.labelSmall!.copyWith(
          color: DesignConst.kPrimaryColor
        ),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 0 ? AppImages.navSelectedHomeIcon : AppImages.navUnSelectedHomeIcon),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 1 ? AppImages.navSelectedVoteDataIcon : AppImages.navUnSelectedVoteDataIcon),
            label: 'Vote Data',
          ),
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 2 ? AppImages.navSelectedCanvassingIcon : AppImages.navUnSelectedCanvassingIcon),
            label: 'Canvassing',
          ),
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 3 ? AppImages.navSelectedMeetingIcon : AppImages.navUnSelectedMeetingIcon),
            label: 'Meeting',
          ),
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 4 ? AppImages.navSelectedCommunicationIcon : AppImages.navUnSelectedCommunicationIcon),
            label: 'Communication',
          ),
          BottomNavigationBarItem(
            icon: AppAssetImage(imagePath: selectedIndex == 5 ? AppImages.navSelectedSettingIcon : AppImages.navUnSelectedSettingIcon),
            label: 'Setting',
          ),
        ],
        useLegacyColorScheme: false,
        unselectedItemColor: const Color.fromARGB(100, 0, 0, 0),
        showUnselectedLabels: true,
        currentIndex: selectedIndex,
        selectedItemColor: DesignConst.kPrimaryColor,
        onTap: onItemTapped,
      ),
    );
  }
}