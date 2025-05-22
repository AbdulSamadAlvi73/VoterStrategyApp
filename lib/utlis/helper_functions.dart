import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'dart:ui' as ui;
import 'dart:typed_data';

import 'package:toastification/toastification.dart';

class BottomSheetsAndDialogs {}

class HelperFunctions {
  void showNotification(String message,{required ToastificationType type}){
    toastification.show(
  title: Text(message),
  type: type,
  autoCloseDuration: const Duration(seconds: 5),
);
  }
}
