import 'package:get/get.dart';

class SmsProvider extends GetxController {
  final List recipientGroupTypes = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedrecipientGroup;
  Object? get selectedrecipientGroup => _selectedrecipientGroup;

  onChangedRecipientGroup(Object? value){
    _selectedrecipientGroup = value;
    update();
  } 

  final List messageTemplates = ['Apple', 'Banana', 'Mango', 'Orange'];
  Object? _selectedmessageTemplate;
  Object? get selectedmessageTemplate => _selectedmessageTemplate;

  onChangedMessageTemplate(Object? value){
    _selectedmessageTemplate = value;
    update();
  } 

  List<String> sendTypes = ['Next', 'Later'];
  String? _selectedSendType;
  String? get selectedSendType => _selectedSendType;

  onChangeStatus(String type){
    _selectedSendType = type;
    update();
  }
}