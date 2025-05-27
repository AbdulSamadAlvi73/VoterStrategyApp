import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:votestrategy/routing/app_navigator.dart';

class UpdateCanvassProvider extends GetxController {
  final ImagePicker picker = ImagePicker();
  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
 
  onChangedDate(DateTime? value){
    _selectedDate = value;
    update();
    AppNavigation.goBack();
  }

  List<String> status = ['Pending', 'In Progress', 'Completed'];
  String? _selectedStatus;
  String? get selectedStatus => _selectedStatus;

  onChangeStatus(String status){
    _selectedStatus = status;
    update();
  }

  XFile? _selectedImage;
  XFile? get selectedImage => _selectedImage;


  onImageSelect() async{
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    _selectedImage = image;
    update();
  }
}