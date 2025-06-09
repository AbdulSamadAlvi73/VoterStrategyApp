import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/tabs/send_messages_tab.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/tabs/send_sms_tab.dart';

import 'tabs/voter_replies_tab.dart';


class CommunicationScreen extends StatelessWidget {
  const CommunicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
        appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
          title: Text(
            'Communication Screen',
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
                labelColor: DesignConst.kPrimaryColor,
                indicatorColor: DesignConst.kPrimaryColor,
                tabs: [
                  Tab(
                    text: 'Send SMS',
                  ),
                  Tab(
                    text: 'Sent Messages',
                  ),
                  Tab(
                    text: 'Voter Replies',
                  )
                ])
        ),
        body: ScreenPadding(
          top: 20,
          child: TabBarView(
            children: [
              SendSmsTab(),
              SendMessagesTab(),
              VoterRepliesTab(),
            ]
            )
          ),
      ),
    );
  }
}