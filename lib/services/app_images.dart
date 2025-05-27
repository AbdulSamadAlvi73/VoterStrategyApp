class AppImages {
  static const assetImagePath = 'assets/images/';
  static const iconsPath = 'assets/icons/';

  static String _concatPathAndImage(String icon, {String? path}) {
    return path == null ? assetImagePath + icon : path + icon;
  }

  // AppIcons
  static final appLogo = _concatPathAndImage("app_logo.svg");
    static final imagePlaceHolderIcon = _concatPathAndImage("image_placeholder.svg");

  // Bottom Nav Icons
  static final navSelectedHomeIcon = _concatPathAndImage("nav_selected_home_icon.svg");
  static final navUnSelectedHomeIcon = _concatPathAndImage("nav_unselected_home_icon.svg");

  static final navSelectedVoteDataIcon = _concatPathAndImage("nav_selected_vote_data_icon.svg");
  static final navUnSelectedVoteDataIcon = _concatPathAndImage("nav_unselected_vote_data_icon.svg");

  static final navSelectedCanvassingIcon = _concatPathAndImage("nav_selected_canvassing_icon.svg");
  static final navUnSelectedCanvassingIcon = _concatPathAndImage("nav_unselected_canvassing_icon.svg");

  static final navSelectedMeetingIcon = _concatPathAndImage("nav_selected_meeting_icon.svg");
  static final navUnSelectedMeetingIcon = _concatPathAndImage("nav_unselected_meeting_icon.svg");

  static final navSelectedCommunicationIcon = _concatPathAndImage("nav_selected_communication_icon.svg");
  static final navUnSelectedCommunicationIcon = _concatPathAndImage("nav_unselected_communication_icon.svg");

  static final navSelectedSettingIcon = _concatPathAndImage("nav_selected_setting_icon.svg");
  static final navUnSelectedSettingIcon = _concatPathAndImage("nav_unselected_setting_icon.svg");

  // growth icons
  static final highGrowthIcon = _concatPathAndImage("high_growth_icon.svg");
  static final lowGrowthIcon = _concatPathAndImage("low_growth_icon.svg");

  // Notification Leading Icons
  static final alartLeadingIcon = _concatPathAndImage('alart_leading_icon.svg');
  static final reminderVote1NotificationIcon = _concatPathAndImage('reminder_vote_1_notification_icon.svg');
  static final reminderVote2NotificationIcon = _concatPathAndImage('reminder_vote_2_notification_icon.svg');
  static final canvassGroupNotificationIcon = _concatPathAndImage('canvass_group_notification_icon.svg');
  static final meetingNotificationIcon = _concatPathAndImage('meeting_notification_icon.svg');

  // Setting Tiles Icons Image
  static final profileSettingSelectedLeadingiconImage = _concatPathAndImage('profile_setting_selected_leading_icon_image.svg');
  static final notificationUnselectedLeadingIconImage = _concatPathAndImage('notification_unselected_leading_icon_image.svg');
  static final constituencyUnselectedLeadingIconImage = _concatPathAndImage('constituency_unselected_leading_icon_image.svg');
  static final activitylogsUnselectedLeadingIconImage = _concatPathAndImage('activitylogs_unseleted_leading_icon_image.svg');
  static final securityUnselectedLeadingIconImage = _concatPathAndImage('security_unselected_leading_icon_image.svg');
}
