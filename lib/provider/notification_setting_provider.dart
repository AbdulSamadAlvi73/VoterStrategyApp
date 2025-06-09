import 'package:get/get.dart';

class NotificationSettingProvider extends GetxController {
    // lower access varabiles
 bool _isTaskReminder = false;
 bool get isTaskReminder => _isTaskReminder;

 bool _isMeetingAlert = false;
 bool get isMeetingAlert => _isMeetingAlert;

 bool _isSupervisorUpdates = false;
 bool get isSupervisorUpdates => _isSupervisorUpdates;

 bool _isSMSViaAlert = false;
 bool get isSMSViaAlert => _isSMSViaAlert;

 bool _isShowNotificationsInApp = false;
 bool get isShowNotificationsInApp => _isShowNotificationsInApp;

 isSwitchTaskReminder(){
  _isTaskReminder = !isTaskReminder;
  update();
 }

 isSwitchMeetingAlert(){
  _isMeetingAlert = !isMeetingAlert;
  update();
 }

 isSwitchSupervisorUpdates(){
  _isSupervisorUpdates = !isSupervisorUpdates;
  update();
 }

 isSwitchSMSViaAlert(bool value){
  _isSMSViaAlert = value;
  update();
 }

 isSwitchShowNotificationsInApp(bool value){
  _isShowNotificationsInApp = value;
  update();
 }

//  Higher access varabiles
  bool _isUpdateCampaign = false;
  bool get isUpdateCampaign => _isUpdateCampaign;

  bool _isMeetingReminder = false;
  bool get isMeetingReminder => _isMeetingReminder;

  bool _isVoterFeedbackAlerts = false;
  bool get isVoterFeedbackAlerts => _isVoterFeedbackAlerts;

  bool _isSmsChannels = false;
  bool get isSmsChannels => _isSmsChannels;

  bool _isEmailChannels = false;
  bool get isEmailChannels => _isEmailChannels;

  bool _isInAppChannels = false;
  bool get isInAppChannels => _isInAppChannels;

 switchToInAppChannels(bool value){
  _isInAppChannels = value;
  update();
 }

 switchToEmailChannels(bool value){
  _isEmailChannels = value;
  update();
 }

 switchToSmsChannels(bool value){
  _isSmsChannels = value;
  update();
 }

 switchtoVoterFeedbackAlerts(){
  _isVoterFeedbackAlerts = !isVoterFeedbackAlerts;
  update();
 }

 switchtoMeetingReminder(){
  _isMeetingReminder = !isMeetingReminder;
  update();
 }

 switchtoCampaignUpdate(){
  _isUpdateCampaign = !isUpdateCampaign;
  update();
 }
}