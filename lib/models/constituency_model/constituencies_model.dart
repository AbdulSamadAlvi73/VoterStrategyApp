import 'package:votestrategy/models/constituency_model/constituency_model.dart' show ConstituencyModel;
import 'package:votestrategy/models/generic_model.dart';

class ConstituenciesModel extends GenericModel {
  List<ConstituencyModel> constituencies = [];

  ConstituenciesModel();

  ConstituenciesModel.fromJson(Map<String,dynamic> json):super.fromJson(json){
    constituencies = (json["constituencies"] as List).map((e) => ConstituencyModel.fromJson(e)).toList();
  }
}