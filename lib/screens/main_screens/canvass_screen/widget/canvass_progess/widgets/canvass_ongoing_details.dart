import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class CanvassOngoingDetails extends StatelessWidget {
  const CanvassOngoingDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _showDetailBox(context, 'Block A', growth: 80, color: DesignConst.kBlockADetailColor),
            _showDetailBox(context, 'Block B', growth: 60, color: DesignConst.kBlockBDetailColor),
          ],
        ),
        AddHeight(0.013),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _showDetailBox(context, 'Block C', growth: 70, color: DesignConst.kBlockCDetailColor),
            _showDetailBox(context, 'Block D', growth: 50, color: DesignConst.kBlockDDetailColor),
          ],
        )
      ],
    );
  }

  Widget _showDetailBox(
    BuildContext context,
    String title, 
      {required double growth,
      required Color color})
      {
    double width = ScreenHelper.getScreenWidth(context);
    return Container(
      height: 125,
      width: width * 0.43,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(DataConst.kLowBorderRadius)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: DesignConst.kDarkTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w400
          ),),
          Text('${growth}%', style: Theme.of(context).textTheme.displayLarge!.copyWith(
            color: DesignConst.kDarkTextColor,
            fontSize: 24,
            fontWeight: FontWeight.w600
          ),),
        ],
      ),
    );
  }
}