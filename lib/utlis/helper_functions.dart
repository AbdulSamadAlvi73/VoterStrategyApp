import 'dart:developer';
import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

class BottomSheetsAndDialogs {}

class HelperFunctions {
  static void showNotification(
    String message, {
    required ToastificationType type,
  }) {
    toastification.dismissAll(delayForAnimation: true);

    toastification.show(
      title: Text(message),
      type: type,
      style: ToastificationStyle.fillColored,
      autoCloseDuration: const Duration(seconds: 5),
    );
  }

  static void showLoading() {
    BotToast.showLoading();
  }

  static void closeAllLoading() {
    BotToast.closeAllLoading();
  }

  static String getImageShortTitle(String input) {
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

  static String getDateText(DateTime? date) {
    if (date == null) {
      return 'Select Date';
    } else {
      print(date);
      return DateFormat('MM/dd/yyyy').format(date);
    }
  }

  static String getTimeText(BuildContext context, TimeOfDay? time) {
    if (time == null) {
      return 'Select Date';
    } else {
      final hour = time.hour;
      final minute = time.minute;

      return TimeOfDay(hour: hour, minute: minute).format(context);
    }
  }


  // MARK: -Convert XFile To Base64
static Future<String> xFileToBase64(XFile xfile) async {
  // XFile ko bytes me convert karo
  Uint8List bytes = await xfile.readAsBytes();

  // Base64 encode karo
  String base64String = base64Encode(bytes);

  // Agar prefix bhi chahiye (API ke liye useful)
  String withPrefix = "data:image/${xfile.path.split('.').last};base64,$base64String";

  return withPrefix; // ya base64String agar sirf plain string chahiye
}

  // MARK: -enumToReadable
  /// Converts an enum value into a human-readable string.
  ///
  /// - Replaces underscores with spaces
  /// - Capitalizes each word
  ///
  /// Example:
  /// ```dart
  /// enum UserRole { SUPER_ADMIN, TEAM_LEAD, MEMBER }
  ///
  /// print(enumToReadable(UserRole.SUPER_ADMIN)); // Super Admin
  /// print(enumToReadable(UserRole.TEAM_LEAD));   // Team Lead
  /// print(enumToReadable(UserRole.MEMBER));      // Member
  /// ```
  static String enumToReadable(Enum selectedEnum) {
    // Step 1: Split enum name into parts by underscore
    final parts = selectedEnum.name.split("_");

    // Step 2: Capitalize first letter of each part, lower the rest
    final capitalized = parts
        .map((word) {
          final lower = word.toLowerCase();
          return "${lower[0].toUpperCase()}${lower.substring(1)}";
        })
        .join(" ");

    // Step 3: Return formatted string
    return capitalized;
  }
}
