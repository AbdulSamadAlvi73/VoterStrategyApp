import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/models/canvass_data_model.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/screens/main_screens/canvass_screen/widget/update_canvass_screen.dart';
import 'package:votestrategy/utlis/helper_widgets/add_width.dart';

class CanvassDetailBox extends StatelessWidget {
  final bool isLosding;
  final CanvassModel canvassModel;
  const CanvassDetailBox({
    super.key,
    this.isLosding = false,
    required this.canvassModel,
  });

  @override
  Widget build(BuildContext context) {
    if (isLosding) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: DesignConst.kVoteApplied, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(children: [

        ],
      ),
      );
    } else {
      return Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: DesignConst.kVoteApplied, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'View All ➜',
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 11,
                    color: DesignConst.kGreyTextColor,
                  ),
                ),
              ),
            ),
            _showCustomTile(
              context,
              title: 'Block',
              subTitle: canvassModel.block,
              color: DesignConst.kVoteApplied,
            ),
            _showCustomTile(
              context,
              title: 'Area',
              subTitle: canvassModel.area,
              color: DesignConst.kVoteApplied,
            ),
            _showCustomTile(
              context,
              title: 'Team',
              subTitle: canvassModel.team,
              color: DesignConst.kVoteApplied,
            ),
            _showCustomTile(
              context,
              title: 'Status',
              isStatus: true,
              subTitle: canvassModel.status,
              color: DesignConst.kVoteApplied,
            ),
            _showCustomTile(
              context,
              isButton: true,
              model: canvassModel,
              color: DesignConst.kVoteApplied,
            ),
          ],
        ),
      );
    }
  }

  Widget _showCustomTile(
    BuildContext context, {
    String title = '',
    String subTitle = '',
    Color color = Colors.transparent,
    bool isButton = false,
    bool isStatus = false,
    CanvassModel? model,
  }) {
    if (isButton) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        shape: Border(bottom: BorderSide(color: color, width: 1), top: BorderSide(color: color, width: 1)),
        title: Row(
        children: [
          CustomButton(title: 'Update', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => UpdateCanvassScreen(model: model!,)));
          }, setWidth: 0.28,),
          AddWidth(0.05),
          CustomButton(title: 'View', onTap: () {
            AppNavigation.navigateTo(AppRoutesNames.canvassProgessScreen);
          }, setWidth: 0.25,),
        ],
      ),
      );
    } else {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        shape: Border(
          bottom:
              isStatus ? BorderSide.none : BorderSide(color: color, width: 1),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 13,
            color: DesignConst.kGreyTextColor,
          ),
        ),
        subtitle:
            isStatus
                ? Text(
                  title,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: color,
                  ),
                )
                : Text(
                  title,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: DesignConst.kDarkTextColor,
                  ),
                ),
      );
    }
  }
}
