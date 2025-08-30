import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/auth_provider.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../../arguments/otp_screen_arg.dart' show OtpScreenArg;
import '../../../routing/app_navigator.dart';
import '../../../routing/app_route_names.dart';

class OtpScreen extends StatefulWidget {
  final OtpScreenArg otpScreenArg;
  const OtpScreen({super.key, required this.otpScreenArg});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  bool isChecked = false;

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
                              'Verification Code',
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            Text(
                              'We have send the verification code to your email address',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            AddHeight(0.06),
                            OtpTextField(
                              focusedBorderColor: DesignConst.kPrimaryColor,
                              cursorColor: Colors.black,
                              numberOfFields: 6,
                              borderWidth: 3,
                              contentPadding: EdgeInsets.zero,
                              onSubmit: (otp) async {
                                print(otp);
                                await val.emailConfirmation(
                                  otp,
                                  widget.otpScreenArg.isUseForResetPassword,
                                );
                              },
                            ),
                            AddHeight(0.03),
                            GestureDetector(
                              onTap: (){
                                AppNavigation.goBack();
                              },
                              child: Text(
                                'Try with Different email',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ),
                          AddHeight(0.03),
                            // AddHeight(0.03),
                            // OtpResendTimer(
                            //   isUseForResetPassword:
                            //       widget.otpScreenArg.isUseForResetPassword,
                            // ),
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
