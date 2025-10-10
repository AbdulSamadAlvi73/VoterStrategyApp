import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../constant/data_const.dart';
import '../../../constant/design_const.dart';
import 'package:votestrategy/services/image_service/app_images.dart';
import 'package:votestrategy/utlis/helper_functions.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import '../../../generic_widgets/textfield/custom_text_field.dart';
import 'package:votestrategy/provider/data_entry_form_provider.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/image/app_asset_image.dart';
import '../../../generic_widgets/drop_down_field/custom_drop_down_field.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';

class DataEntryScreen extends StatefulWidget {
  const DataEntryScreen({super.key});

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  TextEditingController notesController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    Get.put(DataEntryFormProvider());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Data Entry Form',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: GetBuilder<DataEntryFormProvider>(
            builder: (val) {
              return Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: DesignConst.kPrimaryColor,
                      border: Border.all(color: Color(0xffCCCCCC), width: 1),
                      borderRadius: BorderRadius.circular(
                        DataConst.kLowBorderRadius,
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        'Mr. Ali Raza',
                        style: Theme.of(
                          context,
                        ).textTheme.displayMedium!.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: DesignConst.kLighyTextColor,
                        ),
                      ),
                      subtitle: Text(
                        'CNIC 12334-1234567-8   -  456 Oakwood Eve',
                        style: Theme.of(
                          context,
                        ).textTheme.displayMedium!.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: DesignConst.kLighyTextColor,
                        ),
                      ),
                    ),
                  ),
                  AddHeight(0.02),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: DesignConst.kGreyBorderColor,
                        width: 1,
                      ),
                    ),
                    child: ListTile(
                      title: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Last Status: ',
                              style: Theme.of(
                                context,
                              ).textTheme.displayMedium!.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff7B7979),
                              ),
                            ),
                            TextSpan(
                              text: 'Contacted',
                              style: Theme.of(
                                context,
                              ).textTheme.displayMedium!.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.status,
                    onChanged: val.onChangedStatus,
                    label: 'Update Status',

                    selectedItem: val.selectedStatus,
                    hintText: 'Select Status',
                  ),
                  AddHeight(0.02),
                  CustomDropDownField(
                    items: val.contactMethods,
                    onChanged: val.onChangedContactMethod,
                    label: 'Contact Method',
                    selectedItem: val.selectedContactMethod,
                    hintText: 'Select Method',
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Notes/Comments',
                    labelstyle: Theme.of(
                      context,
                    ).textTheme.displayMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: DesignConst.kDarkTextColor,
                    ),
                    maxLines: 7,

                    hint: 'Add any relevant Note.',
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
                    textEditingController: notesController,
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
                                    ? HelperFunctions.getImageShortTitle(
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
                    leading: AppAssetImage(
                      imagePath: AppImages.alartLeadingIcon,
                    ),
                    title: Text(
                      'Report Incorrect info',
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  AddHeight(0.02),
                  CustomButton(title: 'Submit Feedback', onTap: () {}),
                  AddHeight(0.04),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
