import 'package:flutter/material.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/radio_button/custom_radio_box.dart';
import 'package:votestrategy/utlis/helper_widgets/add_width.dart';

import '../../../../models/meeting_data_model.dart';

class MeetingDetailBox extends StatefulWidget {
  final MeetingModel meetingModel;
  final bool isLoading;
  const MeetingDetailBox({
    super.key,
    required this.meetingModel,
    required this.isLoading,
  });

  @override
  State<MeetingDetailBox> createState() => _MeetingDetailBoxState();
}

class _MeetingDetailBoxState extends State<MeetingDetailBox> {
  bool isChecked = false;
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
            title: 'Meeting',
            subTitle: widget.meetingModel.meeting,
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Location',
            subTitle: widget.meetingModel.location,
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Date',
            subTitle: widget.meetingModel.date,
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Expected',
            subTitle: widget.meetingModel.expected,
            color: DesignConst.kVoteSuccess,
          ),
          _showCustomTile(
            context,
            title: 'Status',
            isStatus: true,
            subTitle: widget.meetingModel.status,
            color: DesignConst.kVoteSuccess,
          ),
          _showCheckBoxTile(),
          _showCustomTile(
            context,
            isButton: true,
          ),

        ],
      ),
    );
  }

  Widget _showCheckBoxTile({Color color = DesignConst.kVoteSuccess,}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(
        width: 1,
        color: color
      ),),
      ),
      child: CustomRadioBox(value: true, title: 'Mark Completed'),
    );
  }

  Widget _showCustomTile(
    BuildContext context, {
    String title = '',
    String subTitle = '',
    Color color = DesignConst.kVoteSuccess,
    bool isButton = false,
    bool isStatus = false,
  }) {
    if (isButton) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        title: Row(
        children: [
          CustomButton(title: 'View', onTap: () {}, setWidth: 0.28,),
          AddWidth(0.05),
          CustomButton(title: 'Notes', onTap: () {}, setWidth: 0.25,),
        ],
      ),
      );
    } else {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        shape: Border(
          bottom: BorderSide(color: color, width: 1),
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
                  subTitle,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: color,
                  ),
                )
                : Text(
                  subTitle,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: DesignConst.kDarkTextColor,
                  ),
                ),
      );
    }
  }}