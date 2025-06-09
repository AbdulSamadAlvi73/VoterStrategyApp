import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';

import '../../../../constant/design_const.dart';

class VoterReplieDetailBox extends StatelessWidget {
  const VoterReplieDetailBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: DesignConst.kVoteSuccess, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          _showCustomTile(
            context,
            title: 'Name',
            subTitle: 'Adeel Khan',
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Number',
            subTitle: '0301-xxxxxxx',
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Reply',
            subTitle: '“I will Support Your campaign”',
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Positive',
            isStatus: true,
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            isItButton: true,
            color: DesignConst.kVoteSuccess,
          ),
        ],
      ),
    );
  }

  Widget _showCustomTile(
    BuildContext context, {
    String title = '',
    String subTitle = '',
    required Color color,
    bool isItButton = false,
    bool isStatus = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      shape: Border(
        bottom: isItButton ? BorderSide.none : BorderSide(color: color, width: 1),
      ),
      title:
          isStatus
              ? Text(
                title,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: color,
                ),
              )
              : isItButton 
              ? CustomButton(
                title: 'Reply',
                onTap: (){}
                )
              
              : Text(
                title,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: DesignConst.kGreyTextColor,
                ),
              ),
      subtitle:
          isStatus
              ? null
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
