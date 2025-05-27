import 'package:flutter/material.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../../../constant/data_const.dart';
import '../../../../constant/design_const.dart';

class ScreenTile extends StatelessWidget {
  final String title;
  final String trailing;
  final bool isItStatus;
  const ScreenTile({super.key, required this.title, required this.trailing, this.isItStatus = false});

  @override
  Widget build(BuildContext context) {
  double width = ScreenHelper.getScreenWidth(context);
    return  Container(
        width: width,
        decoration: BoxDecoration(
          color: Color(0xffb8a9ce),
          borderRadius: BorderRadius.circular(DataConst.kLowBorderRadius),
        ),
        child: ListTile(
          title: Text(
            title,
            style:
                Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: DesignConst.kDarkTextColor,
                ),
          ),
          trailing: Text(
            trailing,
            style:
                Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: isItStatus ? 10 : 12,
                  fontWeight: FontWeight.w600,
                  color: isItStatus ? Color(0xffBF1E2E) : DesignConst.kDarkTextColor,
                ),
          ),
        )
      );
  }
}