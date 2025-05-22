import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/screen_widgets/screen_padding.dart';
import 'package:votestrategy/provider/auth_provider.dart';
import 'package:votestrategy/utlis/helper_widgets/add_height.dart';
import 'package:votestrategy/utlis/screen_helper.dart';

import '../../generic_widgets/textfield/custom_text_field.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    if (Get.isRegistered<AuthProvider>()) {
      Get.find<AuthProvider>();
    }else{
      Get.put(AuthProvider());
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double height = ScreenHelper.getScreenHeight(context);
    double width = ScreenHelper.getScreenWidth(context);
    return Scaffold(
      backgroundColor: DesignConst.kPrimaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: height * 0.8,
            width: double.infinity,
            decoration: BoxDecoration(
              color: DesignConst.kScreenBackgroundColor,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(DataConst.kHighBorderRadius),
                topLeft: Radius.circular(DataConst.kHighBorderRadius))
            ),
            child: GetBuilder<AuthProvider>(
              builder: (val) {
                return SingleChildScrollView(
                  child: ScreenPadding(
                    top: height *0.04,
                    child: Column(
                      children: [
                        Text('Sign in to your account',
                        style: Theme.of(context).textTheme.displayLarge,
                        ),
                        Text('Welcome back!',
                        style: Theme.of(context).textTheme.displayMedium,
                        ),
                        AddHeight(0.06),
                        // email text Field
                        CustomTextField(
                          label: 'Email',
                          textEditingController: emailController,
                          showFocusedBorder: true,
                          hint: 'email@gmail.com',
                        ),
                        AddHeight(0.02),
                        // password text Field
                        CustomTextField(
                          textEditingController: passwordController,
                          label: 'Password',
                          showFocusedBorder: true,
                          hint: '1234567890',
                        )
                      ],
                    ),
                  ),
                );
              }
            ),
          ),
        ],
      ),
    );
  }
}