import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/provider/setting_provider.dart';

import '../../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../../generic_widgets/button/custom_toggled_button.dart';
import '../../../../../../provider/notification_setting_provider.dart';
import '../../../../../../routing/app_navigator.dart';
import '../../../../../../utlis/helper_widgets/add_height.dart';

class HigherAccessNotificationSettingScreen extends StatelessWidget {
  final NotificationSettingProvider val;
  const HigherAccessNotificationSettingScreen(this.val, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alert Types',
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Campaign Updates',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Stay informed about campaign progress, milestones, and important updates.',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isUpdateCampaign,
            onTap: val.switchtoCampaignUpdate,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Meeting Reminders',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Receive reminders for scheduled meetings with volunteers, and voters.',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isMeetingReminder,
            onTap: val.switchtoMeetingReminder,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Voter Feedback Alerts',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            'Get notified about new feedback from voters, including surveys and comments.',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff61758A),
            ),
          ),
          trailing: CustomToggledButton(
            isOn: val.isVoterFeedbackAlerts,
            onTap: val.switchtoVoterFeedbackAlerts,
          ),
        ),
        AddHeight(0.02),
        Text(
          'Notification Channels',
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        AddHeight(0.02),
        ListTile(
          minLeadingWidth: 8,
          contentPadding: EdgeInsets.zero,
          leading: Checkbox(
            value: val.isSmsChannels,
            checkColor: Colors.white,
            side: BorderSide(width: 1, color: DesignConst.kPrimaryColor),
            onChanged: (bool? value) {
              val.switchToSmsChannels(value!);
            },
          ),
          title: Text(
            'SMS',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        AddHeight(0.02),
        ListTile(
          minLeadingWidth: 8,
          contentPadding: EdgeInsets.zero,
          leading: Checkbox(
            value: val.isEmailChannels,
            checkColor: Colors.white,
            side: BorderSide(width: 1, color: DesignConst.kPrimaryColor),
            onChanged: (bool? value) {
              val.switchToEmailChannels(value!);
            },
          ),
          title: Text(
            'Email',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        AddHeight(0.02),
        ListTile(
          minLeadingWidth: 8,
          contentPadding: EdgeInsets.zero,
          leading: Checkbox(
            value: val.isInAppChannels,
            checkColor: Colors.white,
            side: BorderSide(width: 1, color: DesignConst.kPrimaryColor),
            onChanged: (bool? value) {
              val.switchToInAppChannels(value!);
            },
          ),
          title: Text(
            'In-App',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(child: SizedBox()),
        Align(
          alignment: Alignment.center,
          child: CustomButton(
            title: 'Test Notification',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: DesignConst.kLighyTextColor
            ),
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
