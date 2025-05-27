import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:votestrategy/routing/app_navigator.dart';

import '../controller/meeting_data_controller.dart';

class CreateMeetingProvider extends GetxController {
// init Controller
  MeetingDataController _controller = MeetingDataController();

  final List locations = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedLocation;
  Object? get selectedLocation => _selectedLocation;

  onChangedLocation(Object? value){
    _selectedLocation = value;
    update();
  }

  final List meetingTypes = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedMeetingType;
  Object? get selectedMeetingType => _selectedMeetingType;

  onChangedMeetingType(Object? value){
    _selectedMeetingType = value;
    update();
  } 

  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
 
  onChangedDate(DateTime? value){
    _selectedDate = value;
    update();
    AppNavigation.goBack();
  }  
}