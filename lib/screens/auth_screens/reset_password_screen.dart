import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/arguments/reset_password_screen_arg.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../constant/data_const.dart';
import '../../constant/design_const.dart';
import '../../generic_widgets/button/custom_button.dart';
import '../../generic_widgets/screen_widgets/screen_padding.dart';
import '../../generic_widgets/textfield/custom_text_field.dart';
import '../../provider/auth_provider.dart';
import '../../routing/app_navigator.dart';
import '../../routing/app_route_names.dart';
import '../../utlis/helper_widgets/add_height.dart';

class ResetPaswordScreen extends StatelessWidget {
  final ResetPasswordScreenArg resetPasswordScreenArg;
  const ResetPaswordScreen({super.key, required this.resetPasswordScreenArg});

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
                              'Reset Password',
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            Text(
                              'Enter your new password',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            AddHeight(0.06),
                            CustomTextField(
                                showShadow: true,
                                label: 'Password',
                                textEditingController: val.passwordController,
                                showFocusedBorder: true,
                                hint: '*********',
                                isPassword: true,
                              ),
                              AddHeight(0.02),
                            CustomTextField(
                                showShadow: true,
                                label: 'Confrim Password',
                                textEditingController: val.confrimPasswordController,
                                showFocusedBorder: true,
                                hint: '*********',
                                isPassword: true,
                              ),
                            AddHeight(0.03),
                            CustomButton(
                                title: 'Confrim',
                                onTap: (){
                                  val.resetPassword(resetPasswordScreenArg.otp);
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
