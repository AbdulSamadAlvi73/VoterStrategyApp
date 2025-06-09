import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/setting_provider.dart';

import '../../../../../constant/design_const.dart';
import '../../../../../provider/notification_setting_provider.dart';
import 'widget/higher_access_notification_setting_screen.dart';
import 'widget/lower_access_notification_setting_screen.dart';

class NotificationSettingScreen extends StatefulWidget {
  final bool isUserHaveHighAccess;
  const NotificationSettingScreen({
    super.key,
    required this.isUserHaveHighAccess,
  });

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(NotificationSettingProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<NotificationSettingProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isToggled = false;

    Switch(
      value: isToggled,
      onChanged: (value) {
        setState(() {
          isToggled = value;
        });
      },
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Setting',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: GetBuilder<NotificationSettingProvider>(
          builder: (val) {
            if (widget.isUserHaveHighAccess) {
              return HigherAccessNotificationSettingScreen(val);
            }else{
              return LowerAccessNotificationSettingScreen(val);
            }
          },
        ),
      ),
    );
  }
}
