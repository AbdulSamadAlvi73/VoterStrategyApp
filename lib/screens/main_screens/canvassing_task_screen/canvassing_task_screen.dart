import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/models/voter_lookup_data_model.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import 'widgets/canvass_house_holder_detail_box.dart';

class CanvassingTaskScreen extends StatelessWidget {
  const CanvassingTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = ScreenHelper.getScreenCompleteHeight(context);
    return Scaffold(
      backgroundColor: DesignConst.kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
                height: height * 0.15,
                child: Center(
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.white),
                    title: Text(
                      'Hello John!',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                    subtitle: Text(
                      'Good Morning!!!',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notifications_on_outlined,
                        color: DesignConst.kLighyTextColor,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: DesignConst.kScreenBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(DataConst.kHighBorderRadius),
                    topRight: Radius.circular(DataConst.kHighBorderRadius),
                  ),
                ),
                child: ScreenPadding(
                  top: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Assigned Area',style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),
                      AppAssetImage(imagePath: AppImages.mapImage),
                      Text('Canvassed Households',style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),
                      AddHeight(0.02),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        itemBuilder: (context,index){
                          return CanvassHouseHolderDetailBox(model: VoterLookupModel(),);
                        }
                        ),
                    ],
                  ),
                ),
              )
          ],
        ),
      )),
    );
  }
}