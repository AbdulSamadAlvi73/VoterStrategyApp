import 'package:get/get.dart';

class ConstituencyProvider extends GetxController {
  List<String> unSelectedZones = ['BlockA', 'BlockB', 'BlockC', 'BlockD', 'BlockE', 'BlockF'];
  List<String> selectedZones = [];

  addFilter(String zoneName) {
    final isFilterSelected = checkingZoneIfSelected(zoneName);
    if (isFilterSelected) {
      selectedZones.remove(zoneName);
    } else {
      selectedZones.add(zoneName);
    }
    update();
  }

  bool checkingZoneIfSelected(String zone) {
    for (var i = 0; i < selectedZones.length; i++) {
      if (zone == selectedZones[i]) {
        return true;
      }
    }
    return false;
  }
}