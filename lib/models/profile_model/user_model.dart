import 'package:votestrategy/models/constituency_model/constituency_model.dart';

class UserModel{
  int id = 0;
  String username = "";
  String email = "";
  String phone_number = "";
  String constituency_id = "";
  String gender = "";
  String email_verified_at = "";
  String password_decrypted = "";
  String profile_pic = "";
  String otp = "";
  String otp_expire_at = "";
  String status = "";
  String created_at = "";
  String updated_at = "";
  String deleted_at = "";
  ConstituencyModel constituency = ConstituencyModel();

  UserModel();

  UserModel.fromJson(Map<String, dynamic> json){
    if (json["id"] is int) {
      id = json["id"];
    }
    if (json["username"] is String) {
      username = json["username"];
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["phone_number"] is String) {
      phone_number = json["phone_number"];
    }
    if (json["constituency_id"] is String) {
      constituency_id = json["constituency_id"];
    }
    if (json["gender"] is String) {
      gender = json["gender"];
    }
    if (json["email_verified_at"] is String) {
      email_verified_at = json["email_verified_at"];
    }
    if (json["password_decrypted"] is String) {
      password_decrypted = json["password_decrypted"];
    }
    if (json["profile_pic"] is String) {
      profile_pic = json["profile_pic"];
    }
    if (json["otp"] is String) {
      otp = json["otp"];
    }
    if (json["otp_expire_at"] is String) {
      otp_expire_at = json["otp_expire_at"];
    }
    if (json["status"] is String) {
      status = json["status"];
    }
    if (json["created_at"] is String) {
      created_at = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updated_at = json["updated_at"];
    }
    if (json["deleted_at"] is String) {
      deleted_at = json["deleted_at"];
    }
    if (json["constituency"] is Map<String, dynamic>) {
      constituency = ConstituencyModel.fromJson(json["constituency"]);
    }
  }
}