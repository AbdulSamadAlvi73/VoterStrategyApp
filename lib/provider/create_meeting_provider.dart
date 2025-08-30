import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/meeting_data_controller.dart';

class CreateMeetingProvider extends GetxController {
  // init Controller
  MeetingDataController _controller = MeetingDataController();

  final List locations = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedLocation;
  Object? get selectedLocation => _selectedLocation;

  onChangedLocation(Object? value) {
    _selectedLocation = value;
    update();
  }

  final List meetingTypes = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedMeetingType;
  Object? get selectedMeetingType => _selectedMeetingType;

  onChangedMeetingType(Object? value) {
    _selectedMeetingType = value;
    update();
  }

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

    print(newDate);
     _selectedDate = newDate;

    update();
  }

  TimeOfDay? _selectedTime;
  TimeOfDay? get selectedTime => _selectedTime;
  TimeOfDay initialTime = TimeOfDay.now();

  onChangedTime(BuildContext context) async {
    var newTime = await showTimePicker(context: context, initialTime: selectedTime ?? initialTime);

    if(newTime == null) return;

     _selectedTime = newTime;

    update();
  }
}
