import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UpdateCanvassProvider extends GetxController {
  final ImagePicker _picker = ImagePicker();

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
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    _selectedImage = image;
    update();
  }
}