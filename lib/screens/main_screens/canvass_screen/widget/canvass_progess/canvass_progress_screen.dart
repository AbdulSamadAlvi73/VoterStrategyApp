import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/widget/canvass_progess/widgets/canvass_ongoing_details.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/widget/canvass_progess/widgets/progess_bar_list.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class CanvassProgressScreen extends StatelessWidget {
  const CanvassProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Campaign Progress',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ScreenPadding(child: 
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('A Block', style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),),
          AddHeight(0.02),
          ProgressBarList(),
          AddHeight(0.03),
          CanvassOngoingDetails()
        ],
      )),
    );
  }
}