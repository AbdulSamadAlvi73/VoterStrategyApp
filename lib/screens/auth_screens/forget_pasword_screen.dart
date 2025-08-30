import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../constant/data_const.dart';
import '../../constant/design_const.dart';
import '../../generic_widgets/button/custom_button.dart';
import '../../generic_widgets/screen_widgets/screen_padding.dart';
import '../../generic_widgets/textfield/custom_text_field.dart';
import '../../provider/auth_provider.dart';
import '../../utlis/helper_widgets/add_height.dart';

class ForgetPaswordScreen extends StatefulWidget {
  const ForgetPaswordScreen({super.key});

  @override
  State<ForgetPaswordScreen> createState() => _ForgetPaswordScreenState();
}

class _ForgetPaswordScreenState extends State<ForgetPaswordScreen> {
    @override
  void initState() {
    // TODO: implement initState
    if (Get.isRegistered<AuthProvider>()) {
      Get.delete<AuthProvider>();
      Get.put(AuthProvider());
    } else {
      Get.put(AuthProvider());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = ScreenHelper.getScreenCompleteHeight(context);

    return Scaffold(
      backgroundColor: DesignConst.kPrimaryColor,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {
                AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
              }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
              SizedBox(height: height * 0.15),
              Container(
                height: height * 0.8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: DesignConst.kScreenBackgroundColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(DataConst.kHighBorderRadius),
                    topLeft: Radius.circular(DataConst.kHighBorderRadius),
                  ),
                ),
                child: GetBuilder<AuthProvider>(
                  builder: (val) {
                    return SingleChildScrollView(
                      child: ScreenPadding(
                        top: height * 0.04,
                        child: Column(
                          children: [
                            Text(
                              'Forgot Password',
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            AddHeight(0.02),
                            Text(
                              'Provide your account email for which you want to reset your password!',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            AddHeight(0.06),
                            CustomTextField(
                                showShadow: true,
                                label: 'Email',
                                textEditingController: val.emailController,
                                showFocusedBorder: true,
                                hint: 'email@gmail.com',
                                isEmail: true,
                              ),
                            AddHeight(0.02),
                            GestureDetector(
                              onTap: (){
                                AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
                              },
                              child: Text(
                                'Back to SignIn',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ),
                            AddHeight(0.03),
                            CustomButton(
                                title: 'Confrim',
                                onTap: (){
                                  val.forgetPassword();
                                },
                              ),
                          AddHeight(0.03),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
