import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'package:toastification/toastification.dart';
import 'package:votestrategy/constant/design_const.dart';
import 'package:votestrategy/generic_widgets/dilogs/date_time_picker_dilog.dart';

class BottomSheetsAndDialogs {
  static showDatePickerDilog(
    BuildContext context, {
    required Function(DateTime) onDateSelected,
  }) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: DesignConst.kScreenBackgroundColor,
          content: DateTimePickerDilog(onDateSelected: onDateSelected),
        );
      },
    );
  }
}

class HelperFunctions {
  static void showNotification(String message, {required ToastificationType type}) {
    toastification.dismissAll(delayForAnimation: true);

    toastification.show(
      title: Text(message),
      type: type,
      style: ToastificationStyle.fillColored,
      autoCloseDuration: const Duration(seconds: 5),
    );
  }

  static   String getImageShortTitle(String input) {
    String input = "mynameismaviaiamasuperman";

    final regex = RegExp('.{1,10}');
    final matches = regex.allMatches(input).toList();

    String result = "";

    for (int i = 0; i < matches.length; i++) {
      result += matches[i].group(0)!;
      if (i != matches.length - 1) {
        result += '....';
        return result;
      }
    }

    print(result);
    return result;
  }
}
