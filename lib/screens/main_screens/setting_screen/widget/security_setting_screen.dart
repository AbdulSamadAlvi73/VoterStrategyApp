import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/setting_provider.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import '../../../../constant/design_const.dart';
import '../../../../controller/auth_controller.dart';
import '../../../../generic_widgets/image/app_asset_image.dart';
import '../../../../generic_widgets/textfield/custom_text_field.dart';
import '../../../../services/app_images.dart';

class SecuritySettingScreen extends StatefulWidget {
  const SecuritySettingScreen({super.key});

  @override
  State<SecuritySettingScreen> createState() => _SecuritySettingScreenState();
}

class _SecuritySettingScreenState extends State<SecuritySettingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Get.put(SettingProvider());
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<SettingProvider>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController currentPassword = TextEditingController();
    TextEditingController newPassword = TextEditingController();
    TextEditingController confirmPassword = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        backgroundColor: DesignConst.kAppBarColor,
        title: Text(
          'Security',
          style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ScreenPadding(
        child: SingleChildScrollView(
          child: GetBuilder<SettingProvider>(
            builder: (val) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Change Password',
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Current Password',
                    labelstyle: Theme.of(context).textTheme.displayMedium!
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w400),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: currentPassword,
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'New Password',
                    labelstyle: Theme.of(context).textTheme.displayMedium!
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w400),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: newPassword,
                  ),
                  AddHeight(0.02),
                  CustomTextField(
                    label: 'Confirm Password',
                    labelstyle: Theme.of(context).textTheme.displayMedium!
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w400),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color(0xffCCCCCC),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textInputType: TextInputType.text,
                    textEditingController: confirmPassword,
                  ),
                  AddHeight(0.02),
                  Text(
                    'Login History',
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  AddHeight(0.02),
                  ListView.builder(
                    itemCount: 3,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Color(0xffE8EDF5),
                          ),
                          child: AppAssetImage(
                            imagePath: AppImages.phoneIconImage
                          ),
                        ),
                        title: Text(
                          'iPhone 13 Pro',
                          style: Theme.of(
                            context,
                          ).textTheme.displaySmall!.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Last Active: 3 days ago',
                              style: Theme.of(
                                context,
                              ).textTheme.displaySmall!.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff4A739C),
                              ),
                            ),
                            AddHeight(0.01),
                            Text(
                              'San Francisco, CA',
                              style: Theme.of(
                                context,
                              ).textTheme.displaySmall!.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff4A739C),
                              ),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.more_horiz_sharp,
                            color: Color(0xff0D141C),
                          ),
                          onPressed: () {},
                        ),
                      );
                    },
                  ),
                  AddHeight(0.04),
                  CustomButton(
                    title: 'Logout', 
                    onTap: () async{
                      await AuthController.logOut();
                    }
                    ),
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
