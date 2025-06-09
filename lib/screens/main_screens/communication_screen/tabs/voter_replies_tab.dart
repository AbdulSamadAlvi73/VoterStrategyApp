import 'package:flutter/material.dart';
import 'package:votestrategy/screens/main_screens/communication_screen/widgets/voter_replie_detail_box.dart';

import '../../../../utlis/helper_widgets/add_height.dart';
import '../widgets/screen_tile.dart';

class VoterRepliesTab extends StatelessWidget {
  const VoterRepliesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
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
          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 3,
            itemBuilder: (context, index) {
              return VoterReplieDetailBox();
            },
          ),
        ],
      ),
    );
    ;
  }
}
