import 'package:flutter/material.dart';
import 'package:votestrategy/generic_widgets/drop_down_field/custom_drop_down_field.dart';
import 'package:votestrategy/generic_widgets/textfield/custom_text_field.dart';
import 'package:votestrategy/models/voter_lookup_data_model.dart';

import '../../../../constant/data_const.dart';
import '../../../../constant/design_const.dart';
import '../../../../generic_widgets/button/custom_button.dart';
import '../../../../utlis/helper_widgets/add_height.dart';

class CanvassHouseHolderDetailBox extends StatefulWidget {
  final VoterLookupModel model;
  const CanvassHouseHolderDetailBox({super.key, required this.model});

  @override
  State<CanvassHouseHolderDetailBox> createState() => _CanvassHouseHolderDetailBoxState();
}

class _CanvassHouseHolderDetailBoxState extends State<CanvassHouseHolderDetailBox> {
  @override
  Widget build(BuildContext context) {
      final List _meetingTypes = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedMeetingType;

  _onChangedMeetingType(Object? value){
    setState(() {
      _selectedMeetingType = value;    
    });
  } 
    TextEditingController notesController = TextEditingController();
    return Container(
      padding: EdgeInsets.only(left: 12),
      margin: EdgeInsets.only(bottom: DataConst.kScreenBottomPadding),
      decoration: BoxDecoration(
        border: Border.all(color: DesignConst.kGreyBorderColor, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.model.name,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.watch_later_outlined,
                color: DesignConst.kDarkTextColor,
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.model.address,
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
                    widget.model.status == VoterLookupStatus.Visited
                        ? Color(0xffBEE7CF)
                        : widget.model.status == VoterLookupStatus.Refused
                        ? Color(0xffECBBC0)
                        : widget.model.status == VoterLookupStatus.Moved
                        ? Color(0xffDEEDEC)
                        : Color(0xffF6E2C3),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                '⬤ ${widget.model.status.name}',
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color:
                      widget.model.status == VoterLookupStatus.Visited
                          ? Color(0xff27AE60)
                          : widget.model.status == VoterLookupStatus.Refused
                          ? Color(0xffBF1E2E)
                          : widget.model.status == VoterLookupStatus.Moved
                          ? Color(0xff6BBFBA)
                          : Color(0xffE09F37),
                ),
              ),
            ),
            AddHeight(0.02),
            CustomDropDownField(
                    items: _meetingTypes,
                    onChanged: _onChangedMeetingType,
                    selectedItem: _selectedMeetingType,
                    hintText: 'Mark Status',
                    hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: DesignConst.kDarkTextColor,
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
                  ),
            AddHeight(0.02),
            CustomTextField(
              label: 'Add Note ( Optional)',
              labelstyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: DesignConst.kDarkTextColor,
              ),
              maxLines: 4,

              hint: ' Write Note....',
              hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: DesignConst.kDropDownFieldHintColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderSide: BorderSide(width: 1, color: Color(0xffCCCCCC)),
                borderRadius: BorderRadius.circular(10),
              ),
              textInputType: TextInputType.text,
              fillColorWhite: false,
              textEditingController: notesController,
            ),
            AddHeight(0.02),
            CustomButton(title: 'Submit Feedback', onTap: () {}),
          ],
        ),
      ),
    );
  }
}
