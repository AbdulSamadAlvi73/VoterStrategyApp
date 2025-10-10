import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/arguments/main_screen_arg.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/provider/metting_data_provider.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/canvass_screen.dart';
import 'package:votestrategy/screens/main_screens/canvassing_task_screen/canvassing_task_screen.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/communication_screen.dart';
import 'package:votestrategy/screens/main_screens/data_entry_screen.dart/data_entry_screen.dart';
import 'package:votestrategy/screens/main_screens/metting_screen/meeting_screen.dart';
import 'package:votestrategy/screens/main_screens/vote_data_screen/vote_data_screen.dart';
import 'package:votestrategy/screens/main_screens/voter_lookup_screen/voter_lookup_screen.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import '../../constant/design_const.dart';
import 'home_screen/home_screen.dart';
import 'setting_screen/setting_screen.dart';

class MainScreen extends StatefulWidget {
  final MainScreenArg mainScreenArg;
  const MainScreen({super.key, required this.mainScreenArg});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(MeetingDataProvider());
    super.initState();
  }

  int selectedIndex = 0;

  List<Widget> highAccessUserWidgetOptions = <Widget>[
    const HomeScreen(),
    const VoteDataScreen(),
    const CanvassScreen(),
    const MeetingScreen(isUserHaveHighAccess: true),
    const CommunicationScreen(),
    const SettingScreen(isUserHaveHighAccess: true),
  ];

  List<Widget> lowAccessUserWidgetOptions = <Widget>[
    const CanvassingTaskScreen(),
    const VoterLookupScreen(),
    const DataEntryScreen(),
    const MeetingScreen(isUserHaveHighAccess: false),
    const SettingScreen(isUserHaveHighAccess: false),
  ];

  void onItemTapped(int index) {
    selectedIndex = index;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    List<BottomNavigationBarItem> highAccessUserNavIcons = [
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 0
                  ? AppImages.navSelectedHomeIcon
                  : AppImages.navUnSelectedHomeIcon,
        ),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 1
                  ? AppImages.navSelectedVoteDataIcon
                  : AppImages.navUnSelectedVoteDataIcon,
        ),
        label: 'Vote Data',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 2
                  ? AppImages.navSelectedCanvassingIcon
                  : AppImages.navUnSelectedCanvassingIcon,
        ),
        label: 'Canvassing',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 3
                  ? AppImages.navSelectedMeetingIcon
                  : AppImages.navUnSelectedMeetingIcon,
        ),
        label: 'Meeting',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 4
                  ? AppImages.navSelectedCommunicationIcon
                  : AppImages.navUnSelectedCommunicationIcon,
        ),
        label: 'Communication',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 5
                  ? AppImages.navSelectedSettingIcon
                  : AppImages.navUnSelectedSettingIcon,
        ),
        label: 'Setting',
      ),
    ];

    List<BottomNavigationBarItem> lowAccessUserNavIcons = [
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 0
                  ? AppImages.navSelectedCanvassTaskIcon
                  : AppImages.navUnSelectedCanvassTaskIcon,
        ),
        label: 'Canvassing Tasks',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 1
                  ? AppImages.navSelectedVoteLookupIcon
                  : AppImages.navUnSelectedVoteLookupIcon,
        ),
        label: 'Voter Lookup',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 2
                  ? AppImages.navSelectedVoteDataIcon
                  : AppImages.navUnSelectedVoteDataIcon,
        ),
        label: 'Data Entry',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 3
                  ? AppImages.navSelectedMeetingIcon
                  : AppImages.navUnSelectedMeetingIcon,
        ),
        label: 'Meeting',
      ),
      BottomNavigationBarItem(
        icon: AppAssetImage(
          imagePath:
              selectedIndex == 4
                  ? AppImages.navSelectedSettingIcon
                  : AppImages.navUnSelectedSettingIcon,
        ),
        label: 'Setting',
      ),
    ];

    return Scaffold(
      body: Center(
        child:
            widget.mainScreenArg.isUserHaveHighAccess
                ? highAccessUserWidgetOptions[selectedIndex]
                : lowAccessUserWidgetOptions[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        unselectedLabelStyle: Theme.of(context).textTheme.labelSmall,
        selectedLabelStyle: Theme.of(
          context,
        ).textTheme.labelSmall!.copyWith(color: DesignConst.kPrimaryColor),
        backgroundColor: DesignConst.kBottomNavBarColor,
        items:
            widget.mainScreenArg.isUserHaveHighAccess
                ? highAccessUserNavIcons
                : lowAccessUserNavIcons,
        unselectedItemColor: const Color.fromARGB(100, 0, 0, 0),
        showUnselectedLabels: true,
        currentIndex: selectedIndex,
        selectedItemColor: DesignConst.kPrimaryColor,
        onTap: onItemTapped,
      ),
    );
  }
}
