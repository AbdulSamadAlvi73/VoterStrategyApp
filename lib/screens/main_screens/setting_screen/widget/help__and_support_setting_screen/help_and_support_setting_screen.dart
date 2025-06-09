import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/help_support_setting_provider.dart';
import 'package:votestrategy/screens/main_screens/setting_screen/widget/help__and_support_setting_screen/widget/faq_question_box.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart'
    show AddHeight;

import '../../../../../constant/design_const.dart';
import '../../../../../generic_widgets/button/custom_button.dart';
import '../../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../../utlis/helper_functions.dart';

class HelpAndSupportSettingScreen extends StatefulWidget {
  const HelpAndSupportSettingScreen({super.key});

  @override
  State<HelpAndSupportSettingScreen> createState() =>
      _HelpAndSupportSettingScreenState();
}

class _HelpAndSupportSettingScreenState
    extends State<HelpAndSupportSettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(HelpSupportSettingProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<HelpSupportSettingProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController notesColtroller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Help',
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: GetBuilder<HelpSupportSettingProvider>(
            builder: (val) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Frequently Asked Questions',
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  ListView.builder(
                    itemCount: val.faqQuestionList.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return FaqQuestionBox(index: index);
                    },
                  ),
                  AddHeight(0.02),
                  Text(
                    'Contact Us',
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () {
                      HelperFunctions.showNotification(
                        'Call Support',
                        type: ToastificationType.success,
                      );
                    },
                    leading: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Color(0xffF0F2F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.call_outlined),
                    ),
                    title: Text(
                      'Call Support',
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_outlined),
                  ),
                  AddHeight(0.02),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () {
                      HelperFunctions.showNotification(
                        'WhatsApp Support',
                        type: ToastificationType.success,
                      );
                    },
                    leading: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Color(0xffF0F2F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.chat_outlined),
                    ),
                    title: Text(
                      'WhatsApp Support',
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_outlined),
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Report an Issue',
                    labelstyle: Theme.of(context).textTheme.displayLarge!
                        .copyWith(fontSize: 22, fontWeight: FontWeight.w700),
                    maxLines: 7,

                    hint: 'Report an Issue...',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.displayLarge!.copyWith(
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
                  AddHeight(0.04),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: CustomButton(title: 'Submit', onTap: () {})),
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
