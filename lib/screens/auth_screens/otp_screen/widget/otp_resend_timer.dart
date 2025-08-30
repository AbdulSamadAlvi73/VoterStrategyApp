import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/provider/auth_provider.dart';

class OtpResendTimer extends StatefulWidget {
  final bool isUseForResetPassword;
  const OtpResendTimer({super.key, required this.isUseForResetPassword, });

  @override
  State<OtpResendTimer> createState() => _OtpResendTimerState();
}

class _OtpResendTimerState extends State<OtpResendTimer> {
  Timer? timer;
  int resendTime = 120;
  bool isUserPressResendOtpButtonNow = false;
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      openResendOtpButton();
    });
    super.initState();
  }

  void openResendOtpButton() {
    // if timer already start
    timer?.cancel();
    resendTime = 120;
    // now start timer
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (resendTime == 0) {
        t.cancel();
        setState(() {
          isUserPressResendOtpButtonNow = true;
        });
      } else {
        setState(() {
          resendTime -= 1;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("$resendTime", style: Theme.of(context).textTheme.displaySmall),
        GestureDetector(
          onTap: () {
            var _controller = Get.find<AuthProvider>();
            if (isUserPressResendOtpButtonNow) {
              _controller.forgetPassword();
            }else{

            }
          },
          child: Text(
            "Re,send Otp",
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color:
                  isUserPressResendOtpButtonNow
                      ? DesignConst.kDarkTextColor
                      : DesignConst.kGreyTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
