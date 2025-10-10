class ConstituencyModel {
  int id = 0;
  String name = "";
  String region_district = "";
  String total_population = "";
  String registered_voters = "";
  String polling_divisions = "";
  int status = 0;
  String created_at = "";
  String updated_at = "";

  ConstituencyModel();

  ConstituencyModel.fromJson(Map<String, dynamic> json) {
    if (json["id"] is int) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["region_district"] is String) {
      region_district = json["region_district"];
    }
    if (json["total_population"] is String) {
      total_population = json["total_population"];
    }
    if (json["registered_voters"] is String) {
      registered_voters = json["registered_voters"];
    }
    if (json["polling_divisions"] is String) {
      polling_divisions = json["polling_divisions"];
    }
    if (json["status"] is int) {
      status = json["status"];
    }
    if (json["created_at"] is String) {
      created_at = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updated_at = json["updated_at"];
    }
  }
}
