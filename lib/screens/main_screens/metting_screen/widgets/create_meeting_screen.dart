import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/drop_down_field/custom_drop_down_field.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/generic_widgets/textfield/custom_text_field.dart';
import 'package:votestrategy/provider/create_meeting_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/helper_widgets/add_width.dart';

class CreateMeetingScreen extends StatefulWidget {
  const CreateMeetingScreen({super.key});

  @override
  State<CreateMeetingScreen> createState() => _CreateMeetingScreenState();
}

class _CreateMeetingScreenState extends State<CreateMeetingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(CreateMeetingProvider());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController meetingColtroller = TextEditingController();
    TextEditingController notesColtroller = TextEditingController();
    TextEditingController expectedAttendeesColtroller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Create New Meeting',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: ScreenPadding(
          child: GetBuilder<CreateMeetingProvider>(
            builder: (val) {
              return Column(
                children: [
                  CustomTextField(
                    label: 'Meeting Name',
                    labelstyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: DesignConst.kDarkTextColor,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hint: 'Meeting Name',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      color: DesignConst.kDropDownFieldHintColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: meetingColtroller,
                    fillColorWhite: false,
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.locations,
                    onChanged: val.onChangedLocation,
                    label: 'Location',
                    selectedItem: val.selectedLocation,
                    hintText: 'Select your location',
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.meetingTypes,
                    onChanged: val.onChangedMeetingType,
                    label: 'Meeting Type',
                    selectedItem: val.selectedMeetingType,
                    hintText: 'Select Meeting Type',
                  ),
                  AddHeight(0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          textEditingController: TextEditingController(
                            text: HelperFunctions.getDateText(val.selectedDate),
                          ),
                          isReadOnly: true,
                          label: 'Date',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1,
                              color: DesignConst.kDropDownFieldBorderColor,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          onTapCallBack: () {
                            val.onChangedDate(context);
                          },
                        ),
                      ),
                      AddWidth(0.02),
                      Expanded(
                        child: CustomTextField(
                          textEditingController: TextEditingController(
                            text: HelperFunctions.getTimeText(
                              context,
                              val.selectedTime,
                            ),
                          ),
                          isReadOnly: true,
                          label: 'Time',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 1,
                              color: DesignConst.kDropDownFieldBorderColor,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          onTapCallBack: () {
                            val.onChangedTime(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Expected Attendees',
                    labelstyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: DesignConst.kDarkTextColor,
                    ),
                    hint: 'Expected Attendees',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      color: DesignConst.kDropDownFieldHintColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: expectedAttendeesColtroller,
                    fillColorWhite: false,
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.locations,
                    onChanged: val.onChangedLocation,
                    label: 'Time',
                    selectedItem: val.selectedLocation,
                    hintText: 'Select Time',
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Add Note',
                    labelstyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: DesignConst.kDarkTextColor,
                    ),
                    maxLines: 7,

                    hint: ' Write Note',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      color: DesignConst.kDropDownFieldHintColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: notesColtroller,
                    fillColorWhite: false,
                  ),
                  AddHeight(0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: 'Cancle',
                          onTap: () {
                            Get.delete<CreateMeetingProvider>();
                            AppNavigation.goBack();
                          },
                          isCancle: true,
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: DesignConst.kDarkTextColor,
                          ),
                        ),
                      ),
                      AddWidth(0.02),
                      Expanded(
                        child: CustomButton(
                          title: 'Save',
                          onTap: () {
                            Get.delete<CreateMeetingProvider>();
                            AppNavigation.goBack();
                          },
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: DesignConst.kLighyTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  AddHeight(0.03),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
