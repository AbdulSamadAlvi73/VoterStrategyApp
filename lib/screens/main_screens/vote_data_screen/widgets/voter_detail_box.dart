import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/models/vote_data_model.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

class VoterDetailBox extends StatelessWidget {
  final VoteModel voteModel;
  final bool isLoading;
  const VoterDetailBox({
    super.key,
    required this.voteModel,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: DesignConst.kVoteSuccess, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [

        ],
      ),
      );
    } else {
      return Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: DesignConst.kVoteSuccess, width: 2),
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
              title: 'Voter Name',
              subTitle: voteModel.voterName,
              color: DesignConst.kVoteSuccess,
            ),
            _showCustomTile(
              context,
              title: 'CNIC',
              subTitle: voteModel.cnic,
              color: DesignConst.kVoteSuccess,
            ),
            _showCustomTile(
              context,
              title: 'Phone',
              subTitle: voteModel.phone,
              color: DesignConst.kVoteSuccess,
            ),
            _showCustomTile(
              context,
              title: 'Area',
              subTitle: voteModel.area,
              color: DesignConst.kVoteSuccess,
            ),
            _showCustomTile(
              context,
              title: 'Status',
              isStatus: true,
              subTitle: voteModel.status,
              color: DesignConst.kVoteSuccess,
            ),
          ],
        ),
      );
    }
  }

  Widget _showCustomTile(
    BuildContext context, {
    required String title,
    required String subTitle,
    required Color color,
    bool isStatus = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      shape: Border(
        bottom: isStatus ? BorderSide.none : BorderSide(color: color, width: 1),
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
