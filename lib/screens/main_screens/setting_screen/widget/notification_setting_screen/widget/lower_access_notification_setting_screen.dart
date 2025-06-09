import 'package:flutter/material.dart';
import 'package:votestrategy/provider/notification_setting_provider.dart';
import 'package:votestrategy/provider/setting_provider.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/button/custom_toggled_button.dart';
import '../../../../../../routing/app_navigator.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class LowerAccessNotificationSettingScreen extends StatelessWidget {
  final NotificationSettingProvider val;
  const LowerAccessNotificationSettingScreen(this.val, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Toggle Options',
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Task Reminders',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Receive reminders for upcoming tasks.',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isTaskReminder,
            onTap: val.isSwitchTaskReminder,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Meeting Alerts',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Get alerts for scheduled meetings.',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isMeetingAlert,
            onTap: val.isSwitchMeetingAlert,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Supervisor Updates',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Stay informed with updates from your supervisor.',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isSupervisorUpdates,
            onTap: val.isSwitchSupervisorUpdates,
          ),
        ),
        AddHeight(0.02),
        Text(
          'Alert Method',
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'SMS',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Receive alerts via SMS.',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: Checkbox(
            value: val.isSMSViaAlert,
            checkColor: Colors.white,
            onChanged: (bool? value) {
              val.isSwitchSMSViaAlert(value!);
            },
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'In-App Notifications',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Receive alerts within the app.',
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: Checkbox(
            value: val.isShowNotificationsInApp,
            checkColor: Colors.white,
            onChanged: (bool? value) {
              val.isSwitchShowNotificationsInApp(value!);
            },
          ),
        ),
        Expanded(child: SizedBox()),
        Align(
          alignment: Alignment.center,
          child: CustomButton(
            title: 'Save',
            onTap: () {
              AppNavigation.goBack();
            },
          ),
        ),
        AddHeight(0.06),
      ],
    );
  }
}
