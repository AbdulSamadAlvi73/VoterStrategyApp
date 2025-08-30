import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

class BottomSheetsAndDialogs {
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

  static void showLoading(){
    BotToast.showLoading();
  }

  static void closeAllLoading(){
    BotToast.closeAllLoading();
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

  static String getDateText(DateTime? date){
    if (date == null) {
      return 'Select Date';
    }else{
      print(date);
      return DateFormat('MM/dd/yyyy').format(date);
    }
  }

    static String getTimeText(BuildContext context, TimeOfDay? time){
    if (time == null) {
      return 'Select Date';
    }else{
      final hour = time.hour;
      final minute = time.minute;

      return TimeOfDay(hour: hour, minute: minute).format(context);
    }
  }
}
