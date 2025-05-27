import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/screens/main_screens/home_screen/widgets/canvass_chart.dart';
import 'package:votestrategy/screens/main_screens/home_screen/widgets/home_ongoing_details.dart';
import 'package:votestrategy/screens/main_screens/home_screen/widgets/voters_chart.dart';
import 'package:votestrategy/services/app_images.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    double height = ScreenHelper.getScreenCompleteHeight(context);
    return Scaffold(
      backgroundColor: DesignConst.kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: height * 0.15,
                child: Center(
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.white),
                    title: Text(
                      'Hello John!',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                    subtitle: Text(
                      'Good Morning!!!',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notifications_on_outlined,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: DesignConst.kScreenBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(DataConst.kHighBorderRadius),
                    topRight: Radius.circular(DataConst.kHighBorderRadius),
                  ),
                ),
                child: ScreenPadding(
                  top: 20,
                  child: Column(
                    children: [
                      HomeOngoingDetails(),
                      AddHeight(0.04),
                      VotersChart(),
                      AddHeight(0.04),
                      CanvassChart(),
                      AddHeight(0.06),
                      Text(
                        'Notifications',
                        style: Theme.of(
                          context,
                        ).textTheme.displayMedium!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      AddHeight(0.02),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return _showNotification(context, 'Zone 3: Town Hall Meeting');
                        },
                      ),
                      AddHeight(0.06),
                      Text(
                        'Alerts',
                        style: Theme.of(
                          context,
                        ).textTheme.displayMedium!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      AddHeight(0.02),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 4,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return _showAlartNotification(
                            context,
                            'Zone 2 turnout dropped by 18%',
                          );
                        },
                      ),
                      AddHeight(0.06),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _showAlartNotification(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffBF1E2E)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          leading: AppAssetImage(imagePath: AppImages.alartLeadingIcon),
          title: Text(title, style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w400
          )),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                child: Container(
                  height: 20,
                  width: 59,
                  decoration: BoxDecoration(
                    color:  DesignConst.kAlartLeadingNotificationColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                  'Take Action',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 8,
                    color: DesignConst.kLighyTextColor
                  ),
                ),
                  ),
                )
                ),
              AddHeight(0.01),
              GestureDetector(
                child: Container(
                  height: 20,
                  width: 59,
                  decoration: BoxDecoration(
                    color: Color(0xff92278F),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                  'View Detail',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 8,
                    color: DesignConst.kLighyTextColor
                  ),
                ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
 
  Widget _showNotification(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color:  DesignConst.reminderVote1NotificationColor,
          borderRadius: BorderRadius.circular(15)
        ),
        child: ListTile(
              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              leading: AppAssetImage(imagePath: AppImages.reminderVote1NotificationIcon),
              title: Text(title, style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w600
              )),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      '92% attended',
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                        color: Color(0xff7B7979)
                      ),
                    ),
                  AddHeight(0.01),
                  Text(
                      'Held on: 25 April, 3:00 PM',
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                        color: Color(0xff7B7979)
                      ),
                    ),
                ],
              ),
            ),
      ),
    );
    }
}
