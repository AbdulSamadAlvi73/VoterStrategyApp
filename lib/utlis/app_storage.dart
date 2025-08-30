import 'package:shared_preferences/shared_preferences.dart';
import 'package:votestrategy/models/auth_model/login_model.dart';

import '../constant/data_const.dart';

class AppStorage {
  static final AppStorage _singleton =  AppStorage._internal();
  static SharedPreferences? _sharedPreferences;
  factory AppStorage() {
    return _singleton;
  }
  static initialize() async {
    _sharedPreferences = await SharedPreferences.getInstance().whenComplete(()=> true
    );
  }

  static setValue(String key, String value) async{
    await _sharedPreferences!.setString(key, value);
  }

  static getValue(String key) {
    if (_sharedPreferences != null) {
      return _sharedPreferences!.getString(key);
    }
    return '';
  }

  static cleanData() {
    return _sharedPreferences!.clear();
  }

  static storeUserData(LoginModel model, {required String password}) async{
    await AppStorage.setValue(DataConst.password, password);
    await AppStorage.setValue(DataConst.email, model.email);
    await AppStorage.setValue(DataConst.userRole, model.role);
    await AppStorage.setValue(DataConst.jWToken, model.token);
    await AppStorage.setValue(DataConst.id, model.id.toString());
    await AppStorage.setValue(DataConst.username, model.username);
  }

  AppStorage._internal();
}