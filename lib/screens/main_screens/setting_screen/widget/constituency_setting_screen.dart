import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/constituency_provider.dart';
import 'package:votestrategy/utlis/helper_functions.dart';

import '../../../../constant/design_const.dart';
import '../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../services/image_service/app_images.dart';
import '../../../../utlis/helper_widgets/add_height.dart' show AddHeight;

class ConstituencySettingScreen extends StatefulWidget {
  const ConstituencySettingScreen({super.key});

  @override
  State<ConstituencySettingScreen> createState() =>
      _ConstituencySettingScreenState();
}

class _ConstituencySettingScreenState extends State<ConstituencySettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(ConstituencyProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<ConstituencyProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController notesController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        centerTitle: true,
        title: Text(
          'Constituency Settings',
          style: Theme.of(context).textTheme.displaySmall!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: GetBuilder<ConstituencyProvider>(
            builder: (val) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AddHeight(0.02),
                  Text(
                    'Assigned Constituency',
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  ListTile(
                    title: Text(
                      'Constituency Name',
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff4A739C),
                      ),
                    ),
                    subtitle: Text(
                      'Greenfield',
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  AddHeight(0.02),
                  Text(
                    'Filters',
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  Wrap(
                    runSpacing: 10,
                    spacing: 10,
                    children: List.generate(val.unSelectedZones.length, (
                      index,
                    ) {
                      return GestureDetector(
                        onTap: () {
                          val.addFilter(val.unSelectedZones[index]);
                        },
                        child: AnimatedContainer(
                          padding: EdgeInsets.all(8),
                          duration: Duration(milliseconds: 500),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color:
                                val.checkingZoneIfSelected(
                                      val.unSelectedZones[index],
                                    )
                                    ? DesignConst.kPrimaryColor
                                    : Color(0xffE8EDF5),
                          ),
                          child: Text(
                            val.unSelectedZones[index],
                            style: Theme.of(
                              context,
                            ).textTheme.displaySmall!.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color:
                                  val.checkingZoneIfSelected(
                                        val.unSelectedZones[index],
                                      )
                                      ? DesignConst.kLighyTextColor
                                      : DesignConst.kDarkTextColor,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  AddHeight(0.02),
                  Text(
                    'Constituency Map',
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  // in future It Will Chnage
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage(AppImages.mapImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Request Change',
                    labelstyle: Theme.of(context).textTheme.displaySmall!
                        .copyWith(fontSize: 22, fontWeight: FontWeight.w700),
                    maxLines: 7,

                    hint: '',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.displaySmall!.copyWith(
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
                  Align(
                    alignment: Alignment.bottomRight,
                    child: CustomButton(
                      title: 'Submit Reply',
                       onTap: (){
                        HelperFunctions.showNotification('Button Clicked', type: ToastificationType.success);
                       },
                       setWidth: 0.4,
                       ),
                  ),
                  AddHeight(0.06),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
