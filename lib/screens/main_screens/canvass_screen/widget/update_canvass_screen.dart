import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/radio_button/custom_check_box.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/generic_widgets/textfield/custom_text_field.dart';
import 'package:votestrategy/models/canvass_data_model.dart';
import 'package:votestrategy/provider/update_canvass_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';

class UpdateCanvassScreen extends StatefulWidget {
  final CanvassModel model;
  const UpdateCanvassScreen({super.key, required this.model});

  @override
  State<UpdateCanvassScreen> createState() => _UpdateCanvassScreenState();
}

class _UpdateCanvassScreenState extends State<UpdateCanvassScreen> {
  final formatter = DateFormat('dd-MM-yyyy');
  final TextEditingController notesColtroller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    Get.put(UpdateCanvassProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<UpdateCanvassProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Update Canvassing Activity',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: ScreenPadding(
          child: GetBuilder<UpdateCanvassProvider>(
            builder: (val) {
              return Column(
                children: [
                  CustomTextField(
                    textEditingController: TextEditingController(
                      text:
                          val.selectedDate != null
                              ? formatter.format(val.selectedDate!)
                              : '',
                    ),
                    isReadOnly: true,
                    hint: 'Select a date',
                    label: 'Date of Activity',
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
                        color: DesignConst.kDropDownFieldBorderColor,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintStyle: Theme.of(context).textTheme.displayMedium!
                        .copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    onTapCallBack:
                        () => BottomSheetsAndDialogs.showDatePickerDilog(
                          context,
                          onDateSelected: val.onChangedDate,
                        ),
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
                  ListTile(
                    title: Text(
                      'Upload Photo',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        letterSpacing: -0.5,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await val.onImageSelect();
                          },
                          child: Container(
                            margin: EdgeInsets.only(top: 10, right: 10),
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xffCCCCCC),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                val.selectedImage != null
                                    ? _getImageShortTitle(
                                      val.selectedImage!.name,
                                    )
                                    : 'Choose File',
                                style: Theme.of(
                                  context,
                                ).textTheme.displayMedium!.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          '(e.g. jpg, png, max 5MB)',
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium!.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 11,
                            color: Color(0xffaeaeae),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AddHeight(0.02),
                  ListTile(
                    title: Text(
                      'Change Status',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        letterSpacing: -0.5,
                      ),
                    ),
                    subtitle: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: val.status.length,
                      itemBuilder: (context, index) {
                        return CustomCheckBox(
                          value: val.selectedStatus == val.status[index] ? true : false,
                          title: val.status[index],
                          onTap: () {
                            val.onChangeStatus(val.status[index]);
                          },
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium!.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                        );
                      },
                    ),
                  ),
                  AddHeight(0.02),
                  CustomButton(
                    title: 'Save',
                    onTap: () {
                      Get.delete<UpdateCanvassProvider>();
                      AppNavigation.goBack();
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  String _getImageShortTitle(String input) {
    String input = "mynameismaviaiamasuperman";

    final regex = RegExp('.{1,10}');
    final matches = regex.allMatches(input).toList();

    String result = "";

    for (int i = 0; i < matches.length; i++) {
      result += matches[i].group(0)!;
      if (i != matches.length - 1) {
        result += '....';
        return result;
      }
    }

    print(result);
    return result;
  }
}
