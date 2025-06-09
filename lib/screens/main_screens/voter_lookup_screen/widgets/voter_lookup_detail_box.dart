import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/models/voter_lookup_data_model.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class VoterLookupDetailBox extends StatelessWidget {
  final VoterLookupModel model;
  const VoterLookupDetailBox({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 12),
      margin: EdgeInsets.only(bottom: DataConst.kScreenBottomPadding),
      decoration: BoxDecoration(
        border: Border.all(
          color: DesignConst.kGreyBorderColor,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              model.name,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            IconButton(onPressed: (){}, icon: Icon(Icons.watch_later_outlined, color: DesignConst.kDarkTextColor,)),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              model.address,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xff7B7979),
              ),
            ),
            AddHeight(0.01),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color:
                    model.status == VoterLookupStatus.Visited
                        ? Color(0xffBEE7CF)
                        : model.status == VoterLookupStatus.Refused
                        ? Color(0xffECBBC0)
                        : model.status == VoterLookupStatus.Moved
                        ? Color(0xffDEEDEC)
                        : Color(0xffF6E2C3),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                        '⬤ ${model.status.name}',
                        style: Theme.of(context).textTheme.displayMedium!.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color:
                              model.status == VoterLookupStatus.Visited
                                  ? Color(0xff27AE60)
                                  : model.status == VoterLookupStatus.Refused
                                  ? Color(0xffBF1E2E)
                                  : model.status == VoterLookupStatus.Moved
                                  ? Color(0xff6BBFBA)
                                  : Color(0xffE09F37),
                        ),
                      ),
            ),
            AddHeight(0.02),
            CustomButton(title: 'Submit Feedback', onTap: () {}),
          ],
        ),
      ),
    );
  }
}
