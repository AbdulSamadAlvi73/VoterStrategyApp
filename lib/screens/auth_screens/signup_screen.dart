import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/generic_widgets/textfield/custom_text_field.dart';
import 'package:votestrategy/provider/auth_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart' show ScreenHelper;

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isChecked = false;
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.2),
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
                            'Sign up to get started',
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                          AddHeight(0.06),
                          // user name field
                          CustomTextField(
                            showShadow: true,
                            label: 'Name',
                            textEditingController: val.nameController,
                            showFocusedBorder: true,
                            hint: 'jeo',
                          ),
                          AddHeight(0.02),
                          // user name field
                          CustomTextField(
                            showShadow: true,
                            label: 'User Name',
                            textEditingController: val.userController,
                            showFocusedBorder: true,
                            hint: 'jeo123',
                          ),
                          AddHeight(0.02),
                          // email text Field
                          CustomTextField(
                            showShadow: true,
                            label: 'Email',
                            textEditingController: val.emailController,
                            showFocusedBorder: true,
                            hint: 'email@gmail.com',
                            isEmail: true,
                          ),
                          AddHeight(0.02),
                          // password text Field
                          CustomTextField(
                            showShadow: true,
                            textEditingController: val.passwordController,
                            label: 'Password',
                            showFocusedBorder: true,
                            hint: '*********',
                            isPassword: true,
                          ),
                          // Confrim password text Field
                          AddHeight(0.02),
                          CustomTextField(
                            showShadow: true,
                            textEditingController: val.confrimPasswordController,
                            label: 'Confrim Password',
                            showFocusedBorder: true,
                            hint: '*********',
                            isPassword: true,
                          ),
                          AddHeight(0.04),
                          CustomButton(title: 'Sign up', onTap: (){
                            val.signUp();
                          }),
                          AddHeight(0.03),
                          RichText(text: TextSpan(
                            children: [
                              TextSpan(text: 'Already have an account? ',style: Theme.of(context).textTheme.displaySmall),
                              TextSpan(text: 'Sign In', style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                color: DesignConst.kPrimaryColor,
                              ),recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    AppNavigation.pushReplacementTo(AppRoutesNames.signinScreen);
                  },),
                            ]
                          )),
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
    );
  }
}