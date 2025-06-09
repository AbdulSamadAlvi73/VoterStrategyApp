import 'package:image_picker/image_picker.dart';

class VoterLookupDataModel {
  final List<VoterLookupDataModel> VoterLookupData = [];
}

class VoterLookupModel {
  final String name = 'Mr. Ali Raza';
  final String address = 'House no 12, Block A';
  final String cnic = '12334-1234567-8';
  final String contactMethod  = 'In Person';
  final String notes  = '';
  final XFile? photo = null;
  final VoterLookupStatus status = VoterLookupStatus.Pending;
}

enum VoterLookupStatus {Pending,Visited,Refused,Moved}