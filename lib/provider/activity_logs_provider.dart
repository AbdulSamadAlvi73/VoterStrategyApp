import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActivityLogsProvider extends GetxController {
  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
  DateTime initialDate = DateTime.now();

  onChangedDate(BuildContext context) async {
    var newDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? initialDate,
      firstDate: initialDate,
      lastDate: DateTime(initialDate.year, initialDate.month + 2, initialDate.day),
    );

    if(newDate == null) return;

     _selectedDate = newDate;

    update();
  }

  List<String> logFilterNames = ['Login', 'SMS Sent', 'Data Entry'];
  List<LogFilter> unSelectedlogFilters = [
    LogFilter.login,
    LogFilter.sMSSent,
    LogFilter.dataEntry,
  ];
  List<LogFilter> selectedlogFilters = [];

  addFilter(LogFilter filter) {
    final isFilterSelected = checkingFilterIfSelected(filter);
    if (isFilterSelected) {
      selectedlogFilters.remove(filter);
    } else {
      selectedlogFilters.add(filter);
    }
    update();
  }

  bool checkingFilterIfSelected(LogFilter filter) {
    for (var i = 0; i < selectedlogFilters.length; i++) {
      if (filter == selectedlogFilters[i]) {
        return true;
      }
    }
    return false;
  }
}

enum LogFilter { login, sMSSent, dataEntry }

enum LogNotifier { userLogged, sMSCampaign, voterData }
