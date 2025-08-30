import 'package:votestrategy/models/generic_model.dart';

class LoginModel extends GenericModel{
  int id = 0;
  String username = '';
  String email = '';
  String role = '';
  String token = '';
  String tokenType = '';

  LoginModel();

  LoginModel.fromJson(Map<String, dynamic> json) : super.fromJson(json) {
    final _json = json["data"];
    if (_json['id'] is int) {
      id = _json['id'];
    }
    if (_json['username'] is String) {
      username = _json['username'];
    }
    if (_json['email'] is String) {
      email = _json['email'];
    }
    if (_json['role'] is String) {
      role = _json['role'];
    }
    if (_json['token'] is String) {
      token = _json['token'];
    }
    if (_json['token_type'] is String) {
      tokenType = _json['token_type'];
    }
  }
}