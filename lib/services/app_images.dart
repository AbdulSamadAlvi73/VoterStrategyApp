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

  static final navSelectedSettingIcon = _concatPathAndImage("nav_selected_setting_icon.svg");
  static final navUnSelectedSettingIcon = _concatPathAndImage("nav_unselected_setting_icon.svg");

  static final navSelectedCanvassingIcon = _concatPathAndImage("nav_selected_canvassing_icon.svg");
  static final navUnSelectedCanvassingIcon = _concatPathAndImage("nav_unselected_canvassing_icon.svg");

  static final navSelectedVoteDataIcon = _concatPathAndImage("nav_selected_vote_data_icon.svg");
  static final navUnSelectedVoteDataIcon = _concatPathAndImage("nav_unselected_vote_data_icon.svg");

  static final navSelectedMeetingIcon = _concatPathAndImage("nav_selected_meeting_icon.svg");
  static final navUnSelectedMeetingIcon = _concatPathAndImage("nav_unselected_meeting_icon.svg");

// growth icons
  static final highGrowthIcon = _concatPathAndImage("high_growth_icon.svg");
  static final lowGrowthIcon = _concatPathAndImage("low_growth_icon.svg");

// Notification Leading Icons
  static final alartLeadingIcon = _concatPathAndImage('alart_leading_icon.svg');
  static final reminderVote1NotificationIcon = _concatPathAndImage('reminder_vote_1_notification_icon.svg');
  static final reminderVote2NotificationIcon = _concatPathAndImage('reminder_vote_2_notification_icon.svg');
  static final canvassGroupNotificationIcon = _concatPathAndImage('canvass_group_notification_icon.svg');
  static final meetingNotificationIcon = _concatPathAndImage('meeting_notification_icon.svg');
}
