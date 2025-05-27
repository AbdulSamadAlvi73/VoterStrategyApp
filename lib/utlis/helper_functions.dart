import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'dart:ui' as ui;
import 'dart:typed_data';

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
  void showNotification(String message, {required ToastificationType type}) {
    toastification.show(
      title: Text(message),
      type: type,
      autoCloseDuration: const Duration(seconds: 5),
    );
  }
}
