import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class HomeOngoingDetails extends StatelessWidget {
  const HomeOngoingDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _showDetailBox(context, 'Registered Voters', value: 45320, subtitle: 'Since last week', growth: 1.2, color: DesignConst.kRegisteredVotersDetailColor),
            _showDetailBox(context, 'Voter Turnout', value: 62.7, subtitle: 'Compared to previous election', growth: -5.3, color: DesignConst.kVoterTurnoutDetailColor),
          ],
        ),
        AddHeight(0.013),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _showDetailBox(context, 'Active Campaigns', value: 60.7, subtitle: 'Since last week', growth: -1.8, color: DesignConst.kActiveCampaignsDetailColor),
            _showDetailBox(context, 'SMS Delivered', value: 60.7, subtitle: '15.6% engagement rate', growth: 5, color: DesignConst.kSMSDeliveredDetailColor),
          ],
        )
      ],
    );
  }

  Widget _showDetailBox(BuildContext context, String title, {required double value, required String subtitle, required double growth, required Color color}){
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
            color: DesignConst.kLighyTextColor,
            fontSize: 10,
            fontWeight: FontWeight.w500
          ),),
          Text('${value}', style: Theme.of(context).textTheme.displayLarge!.copyWith(
            color: DesignConst.kLighyTextColor,
            fontSize: 24,
            fontWeight: FontWeight.w700
          ),),
          RichText(text: TextSpan(
            children: [
              TextSpan(text: '${growth <= 0? '-' : '+'}${growth.toInt()}%', style: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: DesignConst.kLighyTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500
          ),),
              WidgetSpan(child: AppAssetImage(imagePath: growth <= 0? AppImages.lowGrowthIcon : AppImages.highGrowthIcon))
            ]
          )),
          
          Text(subtitle, style: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: DesignConst.kLighyTextColor,
            fontSize: 8,
            fontWeight: FontWeight.w500
          ),),
        ],
      ),
    );
  }
}