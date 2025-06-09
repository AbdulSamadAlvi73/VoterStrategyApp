import 'package:get/get.dart';

import '../routing/app_navigator.dart';

class ActivityLogsProvider extends GetxController {
  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;

  onChangedDate(DateTime? value) {
    _selectedDate = value;
    update();
    AppNavigation.goBack();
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
