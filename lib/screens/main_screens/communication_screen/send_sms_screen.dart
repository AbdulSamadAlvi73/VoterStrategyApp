import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/drop_down_field/custom_drop_down_field.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/sms_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/widgets/message_box.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/widgets/screen_tile.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../../generic_widgets/radio_button/custom_check_box.dart';
import '../../../utlis/helper_widgets/add_height.dart';

class SendSmsScreen extends StatefulWidget {
  const SendSmsScreen({super.key});

  @override
  State<SendSmsScreen> createState() => _SendSmsScreenState();
}

class _SendSmsScreenState extends State<SendSmsScreen> {
  TextEditingController messageController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    Get.put(SmsProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<SmsProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = ScreenHelper.getScreenWidth(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Voter Replies',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: GetBuilder<SmsProvider>(
            builder: (val) {
              return Column(
                children: [
                  ScreenTile(title: 'SMS Sent Today', trailing: '120 / 200'),
                  AddHeight(0.02),
                  ScreenTile(title: 'Constituency', trailing: 'NA-205'),
                  AddHeight(0.02),
                  ScreenTile(title: 'Last Sync', trailing: '5 mins ago'),
                  AddHeight(0.02),
                  ScreenTile(
                    title: 'Access',
                    trailing: 'Restricted to your region',
                    isItStatus: true,
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.recipientGroupTypes,
                    onChanged: val.onChangedRecipientGroup,
                    label: 'Recipient Group',
                    selectedItem: val.selectedrecipientGroup,
                    hintText: 'Select Recipient Group',
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.messageTemplates,
                    onChanged: val.onChangedMessageTemplate,
                    label: 'Message Template',
                    selectedItem: val.selectedmessageTemplate,
                    hintText: 'Select Message Template',
                  ),
                  AddHeight(0.02),
                  MessageBox(messageController: messageController),
                  AddHeight(0.02),
                  ListTile(
                    title: Text(
                      'Change Status',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        letterSpacing: -0.5,
                      ),
                    ),
                    subtitle: SizedBox(
                      width: width * 0.8,
                      height: 100,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: val.sendTypes.length,
                        itemBuilder: (context, index) {
                          return CustomCheckBox(
                            isUsedInHorizontal: true,
                            value:
                                val.selectedSendType == val.sendTypes[index]
                                    ? true
                                    : false,
                            title: val.sendTypes[index],
                            onTap: () {
                              val.onChangeStatus(val.sendTypes[index]);
                            },
                            style: Theme.of(
                              context,
                            ).textTheme.displayMedium!.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  CustomButton(
                    title: 'Save',
                    onTap: () {},
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
