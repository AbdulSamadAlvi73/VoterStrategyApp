import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/sms_data_model.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/widgets/screen_tile.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/widgets/sms_detail_box.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class CommunicationScreen extends StatelessWidget {
  const CommunicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            children: [
              ScreenTile(
                title: 'SMS Sent Today',
                trailing: '120 / 200',
                ),
                AddHeight(0.02),
              ScreenTile(
                title: 'Constituency',
                trailing: 'NA-205',
                ),
                AddHeight(0.02),
              ScreenTile(
                title: 'Last Sync',
                trailing: '5 mins ago',
                ),
                AddHeight(0.02),
              ScreenTile(
                title: 'Access',
                trailing: 'Restricted to your region',
                isItStatus: true,
                ),
                AddHeight(0.02),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context,index){
                    return SMSDetailBox(smsModel: SmsModel(),);
                  }
                  ),
            ],
          ),
        )
        ),
    );
  }
}