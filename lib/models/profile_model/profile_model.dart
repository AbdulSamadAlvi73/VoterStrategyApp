import 'package:votestrategy/models/generic_model.dart';
import 'package:votestrategy/models/profile_model/user_model.dart';

class ProfileModel extends GenericModel {
  UserModel user = UserModel();

  ProfileModel();

  ProfileModel.fromJson(Map<String,dynamic> json):super.fromJson(json){
    if(json["user"] is Map<String,dynamic>){
      user = UserModel.fromJson(json["user"]);
    }
  }
}