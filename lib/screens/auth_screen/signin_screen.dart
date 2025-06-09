import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/button/custom_button.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/auth_provider.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../generic_widgets/textfield/custom_text_field.dart';

final _formKey = GlobalKey<FormState>();

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isChecked = false;
  @override
  void initState() {
    // TODO: implement initState
    if (Get.isRegistered<AuthProvider>()) {
      Get.find<AuthProvider>();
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
        child: Form(
          key: _formKey,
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
                              'Sign in to your account',
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            Text(
                              'Welcome back!',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            AddHeight(0.06),
                            // email text Field
                            CustomTextField(
                              showShadow: true,
                              label: 'Email',
                              textEditingController: emailController,
                              showFocusedBorder: true,
                              hint: 'email@gmail.com',
                              isEmail: true,
                            ),
                            AddHeight(0.02),
                            // password text Field
                            CustomTextField(
                              showShadow: true,
                              textEditingController: passwordController,
                              label: 'Password',
                              showFocusedBorder: true,
                              hint: '*********',
                              isPassword: true,
                            ),
                            ListTile(
                              minLeadingWidth: 8,
                              contentPadding: EdgeInsets.zero,
                              leading: Checkbox(
                                value: isChecked,
                                checkColor: Colors.white,
                                onChanged: (bool? value) {
                                  setState(() {
                                    isChecked = value!;
                                  });
                                },
                              ),
                              title: Text(
                                'Remumber me',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              trailing: Text(
                                'Forgot Password',
                                style: Theme.of(
                                  context,
                                ).textTheme.displaySmall!.copyWith(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                            AddHeight(0.04),
                            CustomButton(
                              title: 'Sign in',
                              onTap: (){
                                print(emailController.text);
                                val.loginIn(emailController.text, passwordController.text);
                              },
                            ),
                            AddHeight(0.03),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Don’t have an account? ',
                                    style:
                                        Theme.of(context).textTheme.displaySmall,
                                  ),
                                  TextSpan(
                                    text: 'Sign up',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.displaySmall!.copyWith(
                                      color: DesignConst.kPrimaryColor,
                                    ),
                                    recognizer:
                                        TapGestureRecognizer()
                                          ..onTap = () {
                                            AppNavigation.pushReplacementTo(
                                              AppRoutesNames.signupScreen,
                                            );
                                          },
                                  ),
                                ],
                              ),
                            ),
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
