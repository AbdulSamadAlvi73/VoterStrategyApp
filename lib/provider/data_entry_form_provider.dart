import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class DataEntryFormProvider extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final List status = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedStatus;
  Object? get selectedStatus => _selectedStatus;

  onChangedStatus(Object? value){
    _selectedStatus = value;
    update();
  } 

  final List contactMethods = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedContactMethod;
  Object? get selectedContactMethod => _selectedContactMethod;

  onChangedContactMethod(Object? value){
    _selectedContactMethod = value;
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